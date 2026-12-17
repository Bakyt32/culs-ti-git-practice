# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

# Build the dictionaries returned by the grammar.
(defn- make-date [year month day]
  {:year year :month month :day day})

(defn- make-time [hour minute]
  {:hour hour :minute minute})

(defn- make-due [date time]
  (var result @{:date date})
  (when time
    (put result :time time))
  result)

(defn- make-add [title tags due duration]
  (var result @{:command :add :title title :tags tags})
  (when due
    (put result :date (get due :date))
    (when (get due :time)
      (put result :time (get due :time))))
  (when (not (nil? duration))
    (put result :duration duration))
  result)

(defn- make-start [title tags time]
  (var result @{:command :start :title title :tags tags})
  (when time
    (put result :time time))
  result)

(defn- make-stop [time]
  (var result @{:command :stop})
  (when time
    (put result :time time))
  result)

(defn- make-done [id]
  @{:command :done :id id})

(defn- make-list [range tags]
  (var result @{:command :list :tags tags})
  (when range
    (put result :range range))
  result)

(defn- duration-hm [hours minutes]
  (+ (* hours 60) minutes))

(defn- duration-h [hours]
  (* hours 60))

(defn- duration-m [minutes]
  minutes)

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")

      # A keyword or token must end at a space or at the end of the line.
      :word-end (if (+ " " -1) 0)

      # Bare titles contain one or more words. The title capture preserves
      # the original spaces between words.
      :bare-char (if-not (set " \"") 1)
      :bare-word (* (! (+ (* "due" :word-end)
                           (* "at" :word-end)
                           (* "for" :word-end)
                           "#"))
                    (some :bare-char))
      :bare-title (<- (* :bare-word (any (* :S :bare-word))))

      # Quoted titles decode only \" and \\ escapes.
      :quoted-char (+ (/ "\\\"" "\"")
                      (/ "\\\\" "\\")
                      (<- (if-not (set "\"\\") 1)))
      :quoted-title (* "\"" (% (some :quoted-char)) "\"" :word-end)
      :title (+ :quoted-title :bare-title)

      # Tags: the capture excludes the leading #.
      :tag (* "#" (<- (some (+ (range "az") (range "09") "-"))) :word-end)
      :tags (group (any (* :S :tag)))

      # Date fields use numeric captures; the grammar checks their ranges.
      :year (number (repeat 4 (range "09")))
      :month (number (+ (* "0" (range "19"))
                        (* "1" (range "02"))))
      :day (number (+ (* "0" (range "19"))
                      (* (range "12") (range "09"))
                      (* "3" (range "01"))))
      :date (/ (* :year "-" :month "-" :day) ,make-date)

      # Time is restricted to 00:00 through 23:59.
      :hour (number (+ (* "0" (range "09"))
                       (* "1" (range "09"))
                       (* "2" (range "03"))))
      :minute (number (* (range "05") (range "09")))
      :time (/ (* :hour ":" :minute) ,make-time)

      # Try the longest duration form first: NhMm, then Nh, then Mm.
      :duration (+ (/ (* (number (some (range "09"))) "h"
                         (number (some (range "09"))) "m")
                      ,duration-hm)
                  (/ (* (number (some (range "09"))) "h")
                     ,duration-h)
                  (/ (* (number (some (range "09"))) "m")
                     ,duration-m))

      # Optional fields always capture either their value or nil.
      :due-time-opt (+ (* :S "at" :S :time)
                       (constant nil))
      :due-segment (/ (* "due" :S :date :due-time-opt) ,make-due)
      :due-opt (+ (* :S :due-segment)
                  (constant nil))
      :duration-opt (+ (* :S "for" :S :duration)
                       (constant nil))
      :start-time-opt (+ (* :S "at" :S :time)
                         (constant nil))
      :stop-time-opt (+ (* :S "at" :S :time)
                        (constant nil))

      # A positive id has no leading zero.
      :id (number (* (range "19") (any (range "09"))))

      # List ranges are keywords, not prefixes of longer words.
      :range (+ (* "today" :word-end (constant :today))
                (* "week" :word-end (constant :week))
                (* "all" :word-end (constant :all)))
      :range-opt (+ (* :S :range)
                    (constant nil))

      :add-command (/ (* "add" :S :title :tags :due-opt :duration-opt)
                      ,make-add)
      :start-command (/ (* "start" :S :title :tags :start-time-opt)
                        ,make-start)
      :stop-command (/ (* "stop" :stop-time-opt)
                       ,make-stop)
      :done-command (/ (* "done" :S :id :word-end)
                       ,make-done)
      :list-command (/ (* "list" :range-opt :tags)
                       ,make-list)

      :main (* :_ (+ :add-command
                     :start-command
                     :stop-command
                     :done-command
                     :list-command)
               :_ -1)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
