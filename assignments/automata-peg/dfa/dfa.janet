# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

# Helper function: check whether a byte belongs to the alphabet.
(defn- alphabet-contains? [alphabet byte]
  (var found false)
  (each symbol alphabet
    (when (= symbol byte)
      (set found true)))
  found)

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (var state (get dfa :start))
  (var rejected false)

  (each byte input
    (when (not rejected)
      (if (not (alphabet-contains? (get dfa :alphabet) byte))
        (set rejected true)
        (let [row (get (get dfa :transitions) state)]
          (if (= row nil)
            (set rejected true)
            (let [next-state (get row byte :missing)]
              (if (= next-state :missing)
                (set rejected true)
                (set state next-state))))))))

  (if rejected
    false
    (if (get (get dfa :accepting) state false)
      true
      false)))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var is-complete true)

  (each state (get dfa :states)
    (let [row (get (get dfa :transitions) state)]
      (if (= row nil)
        (set is-complete false)
        (each symbol (get dfa :alphabet)
          (when (= (get row symbol :missing) :missing)
            (set is-complete false))))))

  (if is-complete true false))

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states [:even :odd]
   :alphabet "ab"
   :start :even
   :accepting {:even true}
   :transitions
   {:even {97 :odd 98 :even}
    :odd  {97 :even 98 :odd}}})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet "01"
   :start :r0
   :accepting {:r0 true}
   :transitions
   {:r0 {48 :r0 49 :r1}
    :r1 {48 :r2 49 :r0}
    :r2 {48 :r1 49 :r2}}})

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states [:start :seen-a :seen-ab]
   :alphabet "ab"
   :start :start
   :accepting {:seen-ab true}
   :transitions
   {:start   {97 :seen-a 98 :start}
    :seen-a  {97 :seen-a 98 :seen-ab}
    :seen-ab {97 :seen-a 98 :start}}})

# Exactly the word `ab`, over {a, b}, with no dead state, so this DFA is incomplete.
(def exactly-ab
  {:states [:start :seen-a :seen-ab]
   :alphabet "ab"
   :start :start
   :accepting {:seen-ab true}
   :transitions
   {:start   {97 :seen-a}
    :seen-a  {98 :seen-ab}
    :seen-ab {}}})
