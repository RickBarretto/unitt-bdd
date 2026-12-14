<h1 align="center"><i>feature ❛<b>Behavior-Driven Design</b>❜</i></h1>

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

Write behavior-driven tests in Arturo with **bdd**, a plugin for [Unitt].
Describe each step alongside the code that runs it.

~~~~ arturo
feature "Shopping cart" ::
    scenario.tags: [checkout] "Adding two apples" ::
        given "an empty cart" -> cart: new []
        when "I add two apples" -> append 'cart ["apple" "apple"]
        then "the cart contains two apples" -> 2 = size cart
~~~~

> [!IMPORTANT]
> Requires **Arturo 0.11** and **Unitt 4.0.0 or later**. Unitt discovers
> `.spec.art` files under `specs/` by default.

[At a glance](#at-a-glance) · [Installation](#installation) ·
[Quick start](#quick-start) · [Run tests](#run-tests) ·
[Write tests](#write-tests) · [Use from Arturo](#use-from-arturo) ·
[Documentation](#documentation)

[Unitt]: https://github.com/RickBarretto/unitt


At a glance
-----------

<p align="center">
    <img src="./docs/terminal.png" width="720" alt="A passing feature showing a rule, scenario and four steps in the terminal." />
</p>

Each sentence in the report comes from the test itself. There is no separate
`.feature` file to maintain.


Installation
------------

~~~~ sh
arturo -p install bdd
~~~~

Run your scenarios alongside your existing tests with the `unitt` command.


Quick start
-----------

Save the opening example as `specs/cart.spec.art`. You can mix `feature` and
`describe` in the same file.

Add BDD to `plugins` in your project's `config.art` to load the DSL for every
spec. For step-by-step output, also register and select the BDD reporter.
Append each entry to its list if you already load other plugins or reporters.

~~~~ arturo
plugins: ["bdd"]
reporters: ["bdd/reporter"]
reporter: "bdd"
~~~~

Run `unitt` from your project root. To see a failure, change `2 = size cart` to
`3 = size cart` and run it again. The report highlights the failed step and
gives you a command to rerun just that scenario.


Run tests
---------

~~~~ sh
unitt
unitt --only checkout
unitt --file specs/cart.spec.art --watch
unitt --reporter json
~~~~


Write tests
-----------

Use `::` for the rest of a file or block. Wrap a scenario in brackets when
another follows. Write one expression with `->` or use brackets for multiple
expressions. A boolean result in `then` becomes an assertion.

Use `background` for steps shared by several scenarios. Use an `outline` to
exercise the same behavior with different values. Keep reusable implementation
in ordinary Arturo functions.

~~~~ arturo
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
~~~~


Use from Arturo
---------------

~~~~ arturo
import 'unitt!
import "bdd/reporter"!

report: unitt\run.plugins:["bdd"] "specs/cart.spec.art"
print unitt\render 'bdd report
~~~~


Documentation
-------------

 -  [Writing features](docs/API.md)
 -  [Command line](docs/CLI.md)
 -  [Programmatic usage and reporting](docs/PROGRAMMATIC.md)
 -  [Standalone example](example)
 -  [More examples](specs)
 -  [Contributing](CONTRIBUTING.md)
 -  [Changelog](CHANGELOG.md)
