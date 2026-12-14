Command line
============

Use the [Unitt CLI] for every run. Keep features alongside ordinary tests in
`specs/*.spec.art`. The plugin adds a vocabulary and an optional
[reporter](PROGRAMMATIC.md#existing-unitt-projects).

| Selection     | Example                                                 |
| ------------- | ------------------------------------------------------- |
| All specs     | `unitt`                                                 |
| One file      | `unitt --file specs/cart.spec.art`                      |
| Scenario      | `unitt --file specs/cart.spec.art --case u701487c49789` |
| Labels        | `unitt --only fast,checkout --exclude slow`             |
| Skipped cases | `unitt --unskip`                                        |
| Watch sources | `unitt --watch`                                         |

Copy the case ID from the failure report. To run only BDD scenarios, give them
a shared tag such as `.tags: [bdd]` and run `unitt --only bdd`.

[Unitt CLI]: https://github.com/RickBarretto/unitt/blob/master/docs/CLI.md


Output
------

Choose `unitt --reporter bdd` after registering the plugin. Use `--output full`
for assertions or `--failed-only` for failures. Unitt 4.0.0 uses its built-in
terminal reporter in watch mode. Run `unitt --reporter json` for
machine-readable results including step attachments.
