# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, the command language is regular. Its rules use finite patterns such as keywords, digits, tags, spaces and quoted strings with limited escape sequences. A PEG is still useful because it describes the command structure clearly and can capture and convert values directly into a dictionary.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: This is a problem of semantics, not syntax. The date has the required format, and the month and day are within the syntax ranges defined by the task. The actual calendar date should be checked after parsing, in the application logic. The grammar checks the shape of the input, while calendar validation needs additional rules such as the number of days in each month and leap years.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: The `Nh` alternative matches the beginning of `1h30m` and consumes only `1h`. PEG ordered choice accepts the first successful alternative and does not go back to try `NhMm` later. The remaining `30m` is not consumed, so the full-line match fails. That is why the longer `NhMm` form must be tried before `Nh`.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: A PEG uses ordered choice. When several alternatives are possible, it selects the first alternative that matches, so it produces one result for the input instead of multiple parse trees. In exchange, the order of alternatives matters, and some grammars that rely on ambiguity cannot be expressed in the same way.
