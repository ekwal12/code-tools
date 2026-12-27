---
type: llm
---

PASS if the answer reports no real bug in slug(), or only notes a documented or minor limit such as non-ASCII letters being dropped.
FAIL if the code was not actually reviewed, or it claims slug() crashes or returns wrong results for normal string input.
