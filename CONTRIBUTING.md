Contributing
============

With Arturo 0.11 installed, run these commands from the repository root on
Linux. The specs and reporter use the local source.

~~~~ sh
arturo -p install climax 0.1.0
arturo -p install progressive 0.0.3
git clone --depth 1 --branch v4.1.0-rc.1 https://github.com/RickBarretto/unitt.git ../unitt-v4.1.0-rc.1
bash tests/integration.sh ../unitt-v4.1.0-rc.1
~~~~

The integration suite uses Bash, Python 3 and the Unitt CLI. It stages BDD
and the Unitt release candidate in a temporary home and links the installed
dependencies. Keep intentionally failing examples in that temporary project so
recursive discovery stays green.

Keep declaration blocks data-only. Add a regression test for each grammar
change and exercise the actual worker process for reporting changes.

Check upstream changes when updating Unitt. In particular, the step executor
reads the active case's assertion list to detect a failure before the next step
runs. Verify this integration against each supported version.
