# Test plan

Fill this in before writing tests. Each feature gets a check and a way to measure it.

| ID | Feature | How it's checked | Coverage point | Status |
| --- | --- | --- | --- | --- |
| F1 | Write then read returns data in order | Scoreboard vs reference queue | fill level bins | Not started |
| F2 | Full flag asserts at DEPTH entries | SVA + directed test | full transition | Not started |
| F3 | Empty flag asserts after last read | SVA + directed test | empty transition | Not started |
| F4 | Write when full is ignored | SVA | write-while-full | Not started |
| F5 | Read when empty is ignored | SVA | read-while-empty | Not started |
| F6 | Simultaneous read and write | Random test | rd&wr same cycle | Not started |
