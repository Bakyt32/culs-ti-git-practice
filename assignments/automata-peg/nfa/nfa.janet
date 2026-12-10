# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)

# Store a collection of states as a table for fast membership checks.
(defn- make-state-set [states]
  (var result @{})
  (each state states
    (put result state true))
  result)

# Check whether a byte belongs to the alphabet.
(defn- alphabet-contains? [alphabet byte]
  (var found false)
  (each symbol alphabet
    (when (= symbol byte)
      (set found true)))
  found)

# Follow epsilon transitions until no new state can be reached.
(defn- epsilon-closure [nfa seed]
  (var closure @{})
  (var pending @[])

  (each state (keys seed)
    (put closure state true)
    (array/push pending state))

  (while (> (length pending) 0)
    (let [state (array/pop pending)
          row (get (get nfa :transitions) state {})
          next-states (get row :epsilon [])]
      (each next-state next-states
        (when (not (get closure next-state false))
          (put closure next-state true)
          (array/push pending next-state)))))

  closure)

# Find all states reachable by reading one byte from the current set.
(defn- move-states [nfa current byte]
  (var result @{})
  (each state (keys current)
    (let [row (get (get nfa :transitions) state {})
          next-states (get row byte [])]
      (each next-state next-states
        (put result next-state true))))
  result)

# Check whether a set contains at least one accepting NFA state.
(defn- contains-accepting? [nfa state-set]
  (var found false)
  (each state (keys state-set)
    (when (get (get nfa :accepting) state false)
      (set found true)))
  found)

# Convert a state set into a sorted tuple. Tuples with equal contents
# can be used as equal table keys in the subset construction.
(defn- subset-name [state-set]
  (tuple/slice (sorted (keys state-set))))

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
  (var current (epsilon-closure nfa (make-state-set [(get nfa :start)])))
  (var rejected false)

  (each byte input
    (when (not rejected)
      (if (not (alphabet-contains? (get nfa :alphabet) byte))
        (set rejected true)
        (set current
          (epsilon-closure nfa (move-states nfa current byte))))))

  (if rejected
    false
    (if (contains-accepting? nfa current)
      true
      false)))

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (let [initial-set (epsilon-closure nfa (make-state-set [(get nfa :start)]))
        initial-subset (subset-name initial-set)
        pending (array initial-subset)
        seen @{}
        dfa-states @[]
        dfa-accepting @{}
        dfa-transitions @{}]

    (put seen initial-subset true)

    (while (> (length pending) 0)
      (let [subset (array/pop pending)
            current (make-state-set subset)
            row @{}]

        (array/push dfa-states subset)

        (when (contains-accepting? nfa current)
          (put dfa-accepting subset true))

        (each byte (get nfa :alphabet)
          (let [moved (move-states nfa current byte)
                closed (epsilon-closure nfa moved)
                next-subset (subset-name closed)]

            (put row byte next-subset)

            (when (not (get seen next-subset false))
              (put seen next-subset true)
              (array/push pending next-subset))))

        (put dfa-transitions subset row)))

    {:states dfa-states
     :alphabet (get nfa :alphabet)
     :start initial-subset
     :accepting dfa-accepting
     :transitions dfa-transitions}))

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  {:states [0 1 2 3]
   :alphabet "ab"
   :start 0
   :accepting {3 true}
   :transitions
   {0 {97 [0 1] 98 [0]}
    1 {97 [2] 98 [2]}
    2 {97 [3] 98 [3]}
    3 {}}})

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  {:states [0 1 2]
   :alphabet "ab"
   :start 0
   :accepting {2 true}
   :transitions
   {0 {97 [0 1] 98 [0]}
    1 {98 [2]}
    2 {}}})

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star
  {:states [0 1]
   :alphabet "ab"
   :start 0
   :accepting {0 true 1 true}
   :transitions
   {0 {:epsilon [1] 97 [0]}
    1 {98 [1]}}})

(def a-plus-or-b-plus
  {:states [0 1 2 3 4]
   :alphabet "ab"
   :start 0
   :accepting {2 true 4 true}
   :transitions
   {0 {:epsilon [1 3]}
    1 {97 [2]}
    2 {97 [2]}
    3 {98 [4]}
    4 {98 [4]}}})
