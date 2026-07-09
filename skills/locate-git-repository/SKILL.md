---
name: locate-git-repository
description: Clone or locate a git repository. Clones the user's fork into ~/work/<owner>/<repo> and adds the upstream remote.
---

# Locate Git Repository

When the user provides a git repository URL, clone the user's fork into `~/work/<owner>/<repo>` and add the original URL as the `upstream` remote.

## Steps

1. Parse the URL to extract `<owner>` and `<repo>` (strip any trailing `.git`).
   - For `https://github.com/grafana/tempo-operator` → owner=`grafana`, repo=`tempo-operator`
   - For `git@github.com:grafana/tempo-operator.git` → owner=`grafana`, repo=`tempo-operator`
2. Determine the fork URL by replacing `<owner>` with the user's GitHub username (`andreasgerstmayr`).
   - Upstream: `https://github.com/grafana/tempo-operator` → Fork: `https://github.com/andreasgerstmayr/tempo-operator`
3. Check if `~/work/<owner>/<repo>` already exists.
   - If yes: `cd ~/work/<owner>/<repo>` and run `git fetch --all` to update all remotes.
   - If no:
     1. Clone the fork: `git clone https://github.com/andreasgerstmayr/<repo>.git ~/work/<owner>/<repo>`
     2. `cd ~/work/<owner>/<repo>`
     3. Add the upstream remote: `git remote add upstream <original-url>`
     4. Fetch upstream and fast-forward the main branch: `git fetch upstream && git merge --ff-only upstream/main` (use `master` if the default branch is `master`).
4. Confirm the current branch, latest commit, and configured remotes to the user.
