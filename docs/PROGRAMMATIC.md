Programmatic usage and reporting
================================

Import Unitt before the reporter in the parent process. Pass `.plugins:["bdd"]`
to `unitt\run` so each worker loads the DSL before executing its spec.

~~~~ arturo
import 'unitt!
import "bdd/reporter"!

report: unitt\run.jobs:2.plugins:["bdd"] ["specs/cart.spec.art" "specs/prices.spec.art"]
print unitt\render.output:"full" 'bdd report
~~~~

Use `report\exitCode` for automation. JSON v1 case nodes store ordered step
dictionaries under `attachments\bdd`. Each has a lowercase `keyword`, expanded
`title` and `status` of `passed`, `failed` or `skipped`. Unitt skips the entire
body of a skipped case, so it has no step attachment.


Existing Unitt projects
-----------------------

Add BDD to `plugins` in `config.art` to enable its DSL in specs. To show steps
alongside ordinary tests, also register and select the BDD reporter.

~~~~ arturo
plugins: ["bdd"]
reporters: ["bdd/reporter"]
reporter: "bdd"
~~~~

To add another reporter, list its registration file in `reporters` and select
its name with `--reporter`. See [Unitt plugin development].

[Unitt plugin development]: https://github.com/RickBarretto/unitt/blob/master/docs/PLUGINS.md
