# Contributing to rocket

Thank you for wanting to make rocket better. Contributions that make the skill more useful, more exact or easier to use are welcome, and so are those that help it work with Launchpad.

## How to propose a change

1. Open an issue that says what you want to change and why: the request that went wrong, the rule that is missing, the reference that is unclear.
2. Fork the repository, make the change on a branch, and open a pull request against `v4.0`.
3. Run the checks before you open it: `python3 scripts/canon_check.py` and `bash scripts/build-zip.sh` must both pass.
4. Add a line to `CHANGELOG.md` saying what changed for the person who uses the skill.

## Sign your work

Every commit ends with a line

```
Signed-off-by: Your Name <you@example.com>
```

By adding it you certify that you have the right to give this contribution under the project's licence, as set out in the [Developer Certificate of Origin](https://developercertificate.org/). `git commit -s` adds the line for you.

Contributions are received under the [Apache License, Version 2.0](LICENSE), the licence of the project.

## The rules every change keeps

- **No figure made up.** The skill structures and computes from the user's team's figures; it never supplies a value, a cost, an effort or a threshold, not even an illustrative one.
- **No company named as an example** in the skill (the README may use a fictional one).
- **No em dash.**
- **Nothing that calls the network.** The skill reads and writes files; it never connects to anything.

## Where the method lives

The method itself (the twelve disciplines, the stages and their gates, the exchange format with Launchpad) is defined in the method's canon, kept by Mathieu Seguy, and only copied into this repository. The copies in `reference/` (`journey-matrix.json`, `disciplines.json`, the exchange files and the others listed in `method.lock.json`) are never edited here: `scripts/canon_check.py` refuses the build when they drift. A change to the method goes to Mathieu and the canon first, then comes down into the skill. Open an issue for it, and say what you would change and why.
