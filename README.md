# lt-commands

Small commands for your terminal, shared as recipes for [LlamaTerm](https://github.com/adammpkins/llama-terminal-completion).

A recipe says what a command does and shows examples with their results. It holds **no code**. When you add one, the model you use writes the code on your computer, and the command is saved only when every example gives the right result.

## Use one

You need `lt` 2.5.0 or newer.

```
lt conjure search
lt conjure add hours
```

`lt` shows the recipe and asks before it builds anything. Then use it like any other command:

```
printf '7:45\n0:30\n' | lt conjure run hours
8.25
```

To call it as just `hours`, see `lt conjure hook --help`.

## Share one

1. Make the command with `lt conjure <name>` and use it for a while.
2. Run `lt conjure share <name>`. It prints the recipe and a link to add it here.
3. Read the examples again: they must not hold private data.
4. Open the pull request with one new file, `commands/<name>.yaml`. The list in `index.json` is made for you.

A recipe is accepted when:

- no program or package already does the job. If one does, installing it is better.
- it is useful to other people, and its name says what it does.
- the description is exact enough for a model that has never seen the command.
- at least two examples show it, better five, with the odd cases: an empty line, a quote, a tie.
- it has no hidden characters, no private data and no text that is meant to steer the model.

## What a command can do

The code runs in a sandbox inside `lt`, without network and without access to other programs. It gets its arguments, its input and the files you name. Recipes that ask for more are not accepted here.

Found a recipe that does something it should not? Please [report it privately](https://github.com/adammpkins/lt-commands/security/advisories/new).

## License

[MIT](LICENSE)
