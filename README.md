<h1 align="center"><i>feature ❛<b>unitt-bdd</b>❜</i></h1>

<p align="center">
    <i>Describe what your software <b>should do</b>.</i>
    <br><br><br>
    <img src="./docs/arturo-light-mode.png#gh-light-mode-only" alt="Arturo logo" width="20" />
    <img src="./docs/arturo-dark-mode.png#gh-dark-mode-only" alt="Arturo logo" width="20" />
    <br>
    <b>~ CODE IS ART ~</b>
    <br><br>
</p>

<p align="center">
    <a href="https://arturo-lang.io/"><img src="https://img.shields.io/badge/language-Arturo-000000?style=flat&amp;colorA=000000&amp;colorB=000000" alt="Language: Arturo" /></a>
    &nbsp;
    <a href="LICENSE"><img src="https://img.shields.io/github/license/RickBarretto/unitt-bdd?style=flat&amp;colorA=000000&amp;colorB=000000" alt="MIT License" /></a>
    &nbsp;
    <a href="https://github.com/RickBarretto/unitt-bdd/actions"><img src="https://img.shields.io/github/actions/workflow/status/RickBarretto/unitt-bdd/test.yml?style=flat&amp;colorA=000000&amp;colorB=000000" alt="CI status" /></a>
</p>


Describe behavior in Arturo. Write each step beside the code that exercises it, and share the resulting story with your team.

```arturo
import "unitt-bdd"!

feature "Shopping cart" ::
    scenario.tags: [checkout] "Adding two apples" ::
        given "an empty cart" -> cart: new []
        when "I add two apples" -> append 'cart ["apple" "apple"]
        then "the cart contains two apples" -> 2 = size cart
```

> [!IMPORTANT]
> Requires **Arturo 0.11** and **Unitt 4**. Unitt discovers `.spec.art` files under `specs/` by default.

[At a glance](#at-a-glance) · [Installation](#installation) · [Quick start](#quick-start) · [Run tests](#run-tests) ·
[Write tests](#write-tests) · [Use from Arturo](#use-from-arturo) · [Documentation](#documentation)

## At a glance

<p align="center">
    <img src="./docs/terminal.png" width="720" alt="A passing feature showing a rule, scenario and four steps in the terminal." />
</p>

Each sentence in the report comes from the test itself. There is no separate `.feature` file to maintain.

## Installation

For development, clone this repository and install the dependencies from its root.

```sh
arturo -p install unitt 4.0.0-rc.2
unitt
```

The examples in this checkout import the local source. The snippets below use the installed package and its `unitt-bdd` executable. See [Contributing](CONTRIBUTING.md) for an isolated package test before publication.

## Quick start

Save the opening example as `specs/cart.spec.art`. You can mix `feature` and `describe` in the same file.

For step-by-step output, add the reporter to your project's `config.art`. If you already load other reporters, append the plugin to the existing list.

```arturo
reporters: ["unitt-bdd/reporter"]
reporter: "bdd"
```

Run `unitt`. This checkout already configures the local reporter, so use `import ./"../src/bdd.art"!` in local specs.

Change the expected count to 3. The report shows the failed step, the two values and a command to rerun the scenario.

## Run tests

```sh
unitt
unitt --only checkout
unitt --file specs/cart.spec.art --watch
unitt --reporter json
```

## Write tests

Use `::` for the rest of a file or block. Wrap a scenario in brackets when another follows. Write one expression with `->` or use brackets for multiple expressions. A boolean result in `then` becomes an assertion.

Use `background` for steps shared by several scenarios. Use an `outline` to exercise the same behavior with different values. Keep reusable implementation in ordinary Arturo functions.

```arturo
feature "Discounts" ::
    outline "Applying a discount" ::
        given "a price of $<price>" -> amount: price
        when "I save $<saving>" -> amount: amount - saving
        then "I pay $<total>" -> amount = total

        examples [
            [price saving total]
            [100   10     90]
            [200   50     150]
        ]
```

## Use from Arturo

```arturo
import 'unitt!
import "unitt-bdd/reporter"!

report: unitt\run "specs/cart.spec.art"
print unitt\render 'bdd report
```

## Documentation

- [Writing features](docs/API.md)
- [Command line](docs/CLI.md)
- [Programmatic usage and reporting](docs/PROGRAMMATIC.md)
- [Examples](specs)
- [Contributing](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)
