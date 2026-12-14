Standalone BDD example
======================

With Arturo 0.11 or later, install Unitt and BDD if needed.

~~~~ sh
arturo -p install unitt 4.0.0
arturo -p install bdd
~~~~

From the BDD checkout, copy this project to a temporary directory and run it.

~~~~ sh
example_dir=$(mktemp -d)
cp -R example/. "$example_dir/"
(cd "$example_dir" && unitt --no-progress)
~~~~

The report should show one passing scenario and the step
`Then the cart contains two apples`. Unitt loads the installed `bdd` package
through `plugins` in `config.art` before running `specs/cart.spec.art`.
