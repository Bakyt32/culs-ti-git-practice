# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer:An NFA can be represented much like a DFA—states, alphabet, start set/state, accepting set, and a transition table whose values are sets of next states (plus optional ε-transitions if supported). A DFA state formed by subset construction can be named canonically from its NFA subset (for example, a sorted list/tuple or a joined keyword/string like :q0+q1). Task 1 usually does not need to be rewritten if nfa->dfa outputs the same DFA structure expected by accepts?, complete?, and state-count.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: A set of n NFA states has 2^n subsets (its power set), which is the maximum number of distinct subset-states subset construction can ever form. It is an upper bound—not always the exact count—because many subsets may be unreachable from the start set or mergeable into fewer equivalence classes.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember the last three symbols (specifically, whether each of the last three positions was a, giving 2^3 = 8 histories) so it knows what is third from the end after future inputs. For example, "aaa" (accepted) and "baa" (rejected) end in different states and are separated by the empty suffix "" (both stay accepted/rejected with no further input).

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: In the standard 4-state NFA where q0 loops on all alphabet symbols and feeds q1 -> q2 -> q3, every step keeps q0 in the active set, so all reachable subsets contain q0. That leaves 8 of the 16 subsets (2^4 = 16, minus the 8 subsets that contain q0) never reached—assuming your NFA includes the q0 self-loop on every symbol.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a state (or set of states) is that set together with all states reachable via zero or more ε-transitions. In nfa-accepts?, you apply it to the start state(s) before reading input and after each symbol step before testing acceptance; in nfa->dfa, you apply it to the initial start subset and to the target set of each delta transition when building new DFA states.
