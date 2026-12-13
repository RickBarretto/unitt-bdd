# Programmatic usage and reporting

Import Unitt before the reporter in the parent process. Each worker imports the DSL in its own feature file.

```arturo
import 'unitt!
import "unitt-bdd/reporter"!

report: unitt\run.jobs:2 ["specs/cart.spec.art" "specs/prices.spec.art"]
print unitt\render.output:"full" 'bdd report
```

Use `report\exitCode` for automation. JSON v1 case nodes store ordered step dictionaries under `attachments\bdd`. Each has a lowercase `keyword`, expanded `title` and `status` of `passed`, `failed` or `skipped`. Unitt skips the entire body of a skipped case, so it has no step attachment.

## Existing Unitt projects

To show steps alongside ordinary tests, register the reporter in `config.art`.

```arturo
reporters: ["unitt-bdd/reporter"]
reporter: "bdd"
```

To add another reporter, list its registration file in `reporters` and select its name with `--reporter`. See [Unitt plugin development](https://github.com/RickBarretto/unitt/blob/master/docs/PLUGINS.md).
