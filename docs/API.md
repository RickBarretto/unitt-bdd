Writing features
================

With BDD loaded through
[Unitt plugins](PROGRAMMATIC.md#existing-unitt-projects) or an explicit
`import "bdd"!`, declare a feature with `feature "description" ::`. The reader
validates the declaration tree before registering the feature with Unitt. Keep
imports, helper definitions and named conditions at file scope.

| Inside                 | Declarations                                                        |
| ---------------------- | ------------------------------------------------------------------- |
| Feature                | Optional leading `background`, then `rule`, `scenario` or `outline` |
| Rule                   | Optional leading `background`, then scenarios or outlines           |
| Background or scenario | `given`, `when` and `then`, repeated as needed                      |
| Outline                | Steps and a final `examples` block                                  |


Blocks and expressions
----------------------

Use `::` when a feature, rule, scenario or outline takes the rest of its
enclosing block. Indentation helps readers. It does not close a block. Use
brackets when another declaration follows at the same level.

~~~~ arturo
feature "Account balance" ::
    background [
        given "a balance of ten dollars" -> balance: 10
    ]

    scenario "A deposit" [
        when "I deposit five dollars" -> balance: balance + 5
        then "I have fifteen dollars" -> balance = 15
    ]

    scenario "A withdrawal" ::
        when "I withdraw five dollars" -> balance: balance - 5

        then "I have five dollars left" [
            expects.be: 'equal? @[5 balance]
        ]
~~~~


Steps
-----

Use `->` for a single expression and `[...]` for longer steps. Repeat a keyword
for another step of the same kind. A boolean result from `then` counts as one
assertion. If the step records explicit assertions, Unitt keeps those results
without counting the return value again. A `then` step that does neither raises
an error.

Only implementation blocks execute as Arturo. Native `when` and bitwise `and`
work inside them. See [Access permissions](../specs/access.spec.art).

A scenario starts with its feature background, then its rule background. Bind
variables in these steps to share them with later steps in the same case.
Create fresh mutable values for each case. An assertion failure or exception
skips the rest of the steps. Unitt marks a case with no assertions pending.


Step arguments
--------------

~~~~ arturo
scenario "Addressing a customer" [
    given.table: [[name] ["Sam"]] "a contact" -> person: table\1\0
    when.text: {
        Hello Sam,
        Your order is ready.
    } "a greeting arrives" -> message: text
    then "it addresses the contact" -> contains? message person
]
~~~~

The table is a block of rows. Text is an Arturo string. The corresponding step
reads its argument as `table` or `text`.


Examples and selection
----------------------

The first row of `examples` supplies distinct column names. Give every
following row one value per name. Use the names directly in code and `<name>`
in step descriptions. Unitt assigns each row a separate case ID. See
[Discounts](../specs/discount.spec.art).

Scenarios and outlines accept `.tags: [fast checkout]`, `.category: 'payments`,
`.skip` and `.skip: condition`. Bind a named boolean condition before the
feature.
