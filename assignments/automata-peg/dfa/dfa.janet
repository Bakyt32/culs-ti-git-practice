# Task 1: deterministic finite automata.
# Self-check: run from assignments/automata-peg with:
# janet dfa/test.janet
#
# A DFA is represented by a table containing:
# :states       - all states
# :alphabet     - allowed input symbols
# :start        - initial state
# :accepting    - table of accepting states
# :transitions  - table of state-to-transition-row mappings
#
# Janet iterates over strings byte by byte. The transition keys below are
# ASCII byte values: a = 97, b = 98, 0 = 48 and 1 = 49.

# Return true if byte belongs to the DFA alphabet.
(defn- alphabet-contains? [alphabet byte]
  (var found false)
  (each symbol alphabet
    (when (= symbol byte)
      (set found true)))
  found)

# Read the input and check whether the final state is accepting.
(defn accepts?
  "Returns true if dfa accepts input, otherwise false.
   A byte outside the alphabet or a missing transition rejects."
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

# Check that every state has a transition for every alphabet symbol.
(defn complete?
  "Returns true if dfa has every required transition."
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

# Return the number of states.
(defn state-count
  "Returns the number of states in dfa."
  [dfa]
  (length (get dfa :states)))


# AUTOMATON 1: even number of a's, over {a, b}.
# Reading a changes parity; reading b keeps the current state.

(def even-as
  {:states [:even :odd]
   :alphabet "ab"
   :start :even
   :accepting {:even true}
   :transitions
   {:even {97 :odd 98 :even}
    :odd  {97 :even 98 :odd}}})


# AUTOMATON 2: binary numbers divisible by 3, over {0, 1}.
# The states represent remainders 0, 1 and 2 modulo 3.

(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet "01"
   :start :r0
   :accepting {:r0 true}
   :transitions
   {:r0 {48 :r0 49 :r1}
    :r1 {48 :r2 49 :r0}
    :r2 {48 :r1 49 :r2}}})


# AUTOMATON 3: words that end with "ab".

(def ends-with-ab
  {:states [:start :seen-a :seen-ab]
   :alphabet "ab"
   :start :start
   :accepting {:seen-ab true}
   :transitions
   {:start   {97 :seen-a 98 :start}
    :seen-a  {97 :seen-a 98 :seen-ab}
    :seen-ab {97 :seen-a 98 :start}}})


# AUTOMATON 4: exactly the word "ab".
# The dead state is omitted, so this DFA is incomplete.

(def exactly-ab
  {:states [:start :seen-a :seen-ab]
   :alphabet "ab"
   :start :start
   :accepting {:seen-ab true}
   :transitions
   {:start   {97 :seen-a}
    :seen-a  {98 :seen-ab}
    :seen-ab {}}})
