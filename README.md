# Code tools

Claude Code agents that find bugs, security holes, failing tests, and code that can be shorter or faster.

## Install

Run these two commands inside [Claude Code](https://code.claude.com/docs):

```
/plugin marketplace add ekwal12/code-tools
```

```
/plugin install code-tools@ekwal12-code-tools
```

## What is inside

| Name | What it does |
|---|---|
| code-checker | Finds bugs, and code that can be shorter or faster |
| test-runner | Runs tests and explains failures |
| security-checker | Looks for security holes in web and app code |
| `/code-tools:new-repo` | Creates GitHub repos with your own sign-in, after you say yes |
| `/code-tools:prompt` | Turns messy text into an expert prompt and starts the right agent |
| `/code-tools:agent-trainer` | Makes new agents and rebuilds old ones by testing them *(tested on small examples)* |

The three agents do not change your code. test-runner can run commands but is told not to edit your project.

Ask for one by name, for example: "Use the code-checker agent on this project".

## License

MIT
