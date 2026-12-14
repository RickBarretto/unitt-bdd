Contributing
============

With Arturo 0.11 installed, run these commands from the repository root on
Linux. The specs and reporter use the local source.

~~~~ sh
arturo -p install unitt 4.0.0
unitt
bash tests/integration.sh
~~~~

The integration suite uses Bash, Python 3 and the Unitt CLI. It stages the
package in a temporary home and links the installed dependencies. Keep
intentionally failing examples in that temporary project so recursive discovery
stays green.

Keep declaration blocks data-only. Add a regression test for each grammar
change and exercise the actual worker process for reporting changes.

Check upstream changes when updating Unitt. In particular, the step executor
reads the active case's assertion list to detect a failure before the next step
runs. Verify this integration against each supported version.
