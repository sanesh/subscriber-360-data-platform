# Git Hands-On Lab: Which Command, When

Prepared by: Jitendra Chauhan

Ten short labs built on real situations. Everything runs on the laptop in a practice folder, so nothing can harm a real project. The outputs shown are from an actual run; commit numbers (hashes) will differ.

## The one picture to remember

A change moves through four places. Every Git command moves something between two of them.

```
 1. Working folder  --git add-->  2. Staging  --git commit-->  3. Local repo  --git push-->  4. GitHub
    (files being                    (chosen for                   (commits on                 (shared with
     edited)                         next commit)                  this laptop)                the team)

                                  3. Local repo  <--git fetch--  4. GitHub     only downloads the news
    1. Working folder and 3. Local repo  <--git pull--  4. GitHub             downloads and updates files
```

There are also **three kinds of branches**, and this explains most confusion:

| Name | Where it lives | Updated by |
|---|---|---|
| `DEV` | Laptop | `commit`, `pull`, `merge` |
| `origin/DEV` | Laptop: a **photo** of GitHub's branch, taken at the last fetch | `fetch`, `pull`, `push` |
| `DEV` on GitHub | GitHub | `push`, merging a PR |

`git branch -a` shows the photo, not GitHub itself. An old photo can still show branches that were deleted on GitHub.

---

## Setup: a practice GitHub and two developers

`remote.git` plays the role of GitHub. `ravi` and `neha` are two developers' laptops.

```bash
mkdir -p ~/git-lab && cd ~/git-lab
git init --bare -b DEV remote.git
git clone remote.git ravi
cd ~/git-lab/ravi
git config user.name "Ravi" && git config user.email "ravi@example.com"
git checkout -b DEV
```

Output:

```text
$ git init --bare -b DEV remote.git
Initialized empty Git repository in /home/cloud/git-lab/remote.git/
$ git clone remote.git ravi
Cloning into 'ravi'...
warning: You appear to have cloned an empty repository.
done.
$ git checkout -b DEV
Switched to a new branch 'DEV'
```

```bash
echo "# Subscriber 360" > README.md
git add README.md
git commit -m "S360-000 Project setup"
git push -u origin DEV
git push origin DEV:UAT
cd ~/git-lab && git clone remote.git neha
cd ~/git-lab/neha
git config user.name "Neha" && git config user.email "neha@example.com"
```

Output:

```text
$ git commit -m "S360-000 Project setup"
[DEV (root-commit) 01be6b0] S360-000 Project setup
 1 file changed, 1 insertion(+)
 create mode 100644 README.md
$ git push -u origin DEV
To /home/cloud/git-lab/remote.git
 * [new branch]      DEV -> DEV
branch 'DEV' set up to track 'origin/DEV'.
$ git push origin DEV:UAT
To /home/cloud/git-lab/remote.git
 * [new branch]      DEV -> UAT
$ cd ~/git-lab && git clone remote.git neha
Cloning into 'neha'...
done.
```

To start again at any time: `rm -rf ~/git-lab`

---

## Lab 1: Save work step by step

**Situation:** a file was created. How does it reach GitHub?

**Commands:** `status`, `add`, `commit`, `push`, `log`

```bash
cd ~/git-lab/ravi
echo "CREATE SCHEMA RAW;" > schemas.sql
git status --short
```

Output:

```text
$ git status --short
?? schemas.sql
```

`??` means Git sees the file but is not tracking it.

```bash
git add schemas.sql
git status --short
```

Output:

```text
$ git status --short
A  schemas.sql
```

`A` means it is staged: chosen for the next commit.

```bash
git commit -m "S360-101 Create schemas"
git status
```

Output:

```text
$ git commit -m "S360-101 Create schemas"
[DEV 37c4589] S360-101 Create schemas
 1 file changed, 1 insertion(+)
 create mode 100644 schemas.sql
$ git status
On branch DEV
Your branch is ahead of 'origin/DEV' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
```

The message *ahead by 1 commit* means it is saved on the laptop but GitHub does not have it yet.

```bash
git push
git log --oneline
```

Output:

```text
$ git push
To /home/cloud/git-lab/remote.git
   01be6b0..37c4589  DEV -> DEV
$ git log --oneline
37c4589 S360-101 Create schemas
01be6b0 S360-000 Project setup
```

**Remember:** run `git status` before and after every command while learning. It says where things stand and often suggests the next command.

---

## Lab 2: Work on a feature branch

**Situation:** a new story starts. DEV must stay untouched until review.

**Commands:** `checkout -b`, `push -u`, `branch`

```bash
git checkout DEV
git pull
git checkout -b feature/S360-102
echo "CREATE TABLE RAW_CUSTOMERS;" > tables.sql
git add tables.sql
git commit -m "S360-102 Create customer table"
git push -u origin feature/S360-102
git branch -a
```

Output:

```text
$ git checkout DEV
Already on 'DEV'
Your branch is up to date with 'origin/DEV'.
$ git pull
Already up to date.
$ git checkout -b feature/S360-102
Switched to a new branch 'feature/S360-102'
$ git commit -m "S360-102 Create customer table"
[feature/S360-102 a1d24fc] S360-102 Create customer table
 1 file changed, 1 insertion(+)
 create mode 100644 tables.sql
$ git push -u origin feature/S360-102
To /home/cloud/git-lab/remote.git
 * [new branch]      feature/S360-102 -> feature/S360-102
branch 'feature/S360-102' set up to track 'origin/feature/S360-102'.
$ git branch -a
  DEV
* feature/S360-102
  remotes/origin/DEV
  remotes/origin/UAT
  remotes/origin/feature/S360-102
```

`-u` is needed only on the first push of a branch. It links the two, so later a plain `git push` is enough.

Before raising a PR, check what it will contain:

```bash
git log --oneline origin/DEV..feature/S360-102
git diff --stat origin/DEV feature/S360-102
```

Output:

```text
$ git log --oneline origin/DEV..feature/S360-102
a1d24fc S360-102 Create customer table
$ git diff --stat origin/DEV feature/S360-102
 tables.sql | 1 +
 1 file changed, 1 insertion(+)
```

If the first command shows nothing, GitHub will say *No commits between DEV and feature*.

---

## Lab 3: fetch or pull?

**Situation:** Neha pushed something. Ravi wants to know what, before changing his files.

**Commands:** `fetch`, `log`, `pull`

```bash
cd ~/git-lab/neha
git pull
echo "Owner: data team" >> README.md
git commit -am "S360-103 Add owner"
git push
```

Output:

```text
$ git pull
From /home/cloud/git-lab/remote
   01be6b0..37c4589  DEV              -> origin/DEV
 * [new branch]      feature/S360-102 -> origin/feature/S360-102
Updating 01be6b0..37c4589
Fast-forward
 schemas.sql | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 schemas.sql
$ git commit -am "S360-103 Add owner"
[DEV fec0058] S360-103 Add owner
 1 file changed, 1 insertion(+)
$ git push
To /home/cloud/git-lab/remote.git
   37c4589..fec0058  DEV -> DEV
```

Now on Ravi's laptop:

```bash
cd ~/git-lab/ravi
git checkout DEV
git fetch
git log --oneline DEV..origin/DEV
tail -1 README.md
```

Output:

```text
$ git checkout DEV
Switched to branch 'DEV'
Your branch is up to date with 'origin/DEV'.
$ git fetch
From /home/cloud/git-lab/remote
   37c4589..fec0058  DEV        -> origin/DEV
$ git log --oneline DEV..origin/DEV
fec0058 S360-103 Add owner
$ tail -1 README.md
# Subscriber 360
```

`fetch` updated the photo `origin/DEV`. Ravi's own file has **not** changed yet.

```bash
git pull
tail -1 README.md
```

Output:

```text
$ git pull
Updating 37c4589..fec0058
Fast-forward
 README.md | 1 +
 1 file changed, 1 insertion(+)
$ tail -1 README.md
Owner: data team
```

**Remember:** `git pull` = `git fetch` + `git merge`. Use `fetch` to look, `pull` to update.

---

## Lab 4: Push rejected (fetch first)

**Situation:** two people committed to the same branch. The second push fails.

**Commands:** `pull --rebase`, `push`

```bash
cd ~/git-lab/neha
git pull
echo "-- roles" > roles.sql && git add roles.sql && git commit -m "Neha: roles" && git push
cd ~/git-lab/ravi
echo "-- grants" > grants.sql && git add grants.sql && git commit -m "Ravi: grants"
git push
```

Output:

```text
$ git pull
Already up to date.
$ echo "-- roles" > roles.sql && git add roles.sql && git commit -m "Neha: roles" && git push
[DEV 4af27fe] Neha: roles
 1 file changed, 1 insertion(+)
 create mode 100644 roles.sql
To /home/cloud/git-lab/remote.git
   fec0058..4af27fe  DEV -> DEV
$ echo "-- grants" > grants.sql && git add grants.sql && git commit -m "Ravi: grants"
[DEV 342d48f] Ravi: grants
 1 file changed, 1 insertion(+)
 create mode 100644 grants.sql
$ git push
To /home/cloud/git-lab/remote.git
 ! [rejected]        DEV -> DEV (fetch first)
error: failed to push some refs to '/home/cloud/git-lab/remote.git'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. If you want to integrate the remote changes, use
hint: 'git pull' before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```

GitHub has a commit that this laptop does not. Bring it in first, then push:

```bash
git pull --rebase
git push
git log --oneline -3
```

Output:

```text
$ git pull --rebase
From /home/cloud/git-lab/remote
   fec0058..4af27fe  DEV        -> origin/DEV
Rebasing (1/1)

                                                                                
Successfully rebased and updated refs/heads/DEV.
$ git push
To /home/cloud/git-lab/remote.git
   4af27fe..cc063a0  DEV -> DEV
$ git log --oneline -3
cc063a0 Ravi: grants
4af27fe Neha: roles
fec0058 S360-103 Add owner
```

`--rebase` places the local commit after the downloaded ones, so the history stays in one line.

**Remember:** never answer a rejected push with `--force` on a shared branch. It deletes the other person's work.

---

## Lab 5: Branches deleted on GitHub still show locally

**Situation:** a PR was merged and the branch was deleted on GitHub, but `git branch -a` still lists it.

**Commands:** `fetch --prune`, `branch -vv`, `branch -D`

Neha merges the feature and deletes the branch, as GitHub does with *Squash and merge* and *Delete branch*:

```bash
cd ~/git-lab/neha
git pull
git merge --squash origin/feature/S360-102
git commit -m "S360-102 Create customer table"
git push
git push origin --delete feature/S360-102
```

Output:

```text
$ git pull
From /home/cloud/git-lab/remote
   4af27fe..cc063a0  DEV        -> origin/DEV
Updating 4af27fe..cc063a0
Fast-forward
 grants.sql | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 grants.sql
$ git merge --squash origin/feature/S360-102
Automatic merge went well; stopped before committing as requested
Squash commit -- not updating HEAD
$ git commit -m "S360-102 Create customer table"
[DEV 104f6ed] S360-102 Create customer table
 1 file changed, 1 insertion(+)
 create mode 100644 tables.sql
$ git push
To /home/cloud/git-lab/remote.git
   cc063a0..104f6ed  DEV -> DEV
$ git push origin --delete feature/S360-102
To /home/cloud/git-lab/remote.git
 - [deleted]         feature/S360-102
```

On Ravi's laptop a normal fetch does **not** remove it:

```bash
cd ~/git-lab/ravi
git fetch
git branch -a
```

Output:

```text
$ git fetch
From /home/cloud/git-lab/remote
   cc063a0..104f6ed  DEV        -> origin/DEV
$ git branch -a
* DEV
  feature/S360-102
  remotes/origin/DEV
  remotes/origin/UAT
  remotes/origin/feature/S360-102
```

**Step 1. Clean the photo** (`remotes/origin/...`):

```bash
git fetch --prune
git branch -a
```

Output:

```text
$ git fetch --prune
From /home/cloud/git-lab/remote
 - [deleted]         (none)     -> origin/feature/S360-102
$ git branch -a
* DEV
  feature/S360-102
  remotes/origin/DEV
  remotes/origin/UAT
```

**Step 2. Find local branches whose GitHub copy is gone:**

```bash
git branch -vv
```

Output:

```text
$ git branch -vv
* DEV              cc063a0 [origin/DEV: behind 1] Ravi: grants
  feature/S360-102 a1d24fc [origin/feature/S360-102: gone] S360-102 Create customer table
```

**Step 3. Update DEV and delete the local branch:**

```bash
git checkout DEV
git pull
git branch -d feature/S360-102
```

Output:

```text
$ git checkout DEV
Already on 'DEV'
Your branch is behind 'origin/DEV' by 1 commit, and can be fast-forwarded.
  (use "git pull" to update your local branch)
$ git pull
Updating cc063a0..104f6ed
Fast-forward
 tables.sql | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tables.sql
$ git branch -d feature/S360-102
error: the branch 'feature/S360-102' is not fully merged.
If you are sure you want to delete it, run 'git branch -D feature/S360-102'
```

`-d` is the safe delete. It refuses here because a squash merge creates a new commit, so Git cannot see that the work is in DEV. First confirm that DEV has the file, then use the strong delete:

```bash
ls tables.sql
git branch -D feature/S360-102
git branch -a
```

Output:

```text
$ ls tables.sql
tables.sql
$ git branch -D feature/S360-102
Deleted branch feature/S360-102 (was a1d24fc).
$ git branch -a
* DEV
  remotes/origin/DEV
  remotes/origin/UAT
```

| To delete | Command |
|---|---|
| Local branch, merged | `git branch -d <branch>` |
| Local branch, after a squash merge | `git branch -D <branch>` |
| Branch on GitHub | `git push origin --delete <branch>` |
| Old `remotes/origin/...` entries | `git fetch --prune` |

To prune automatically on every fetch: `git config --global fetch.prune true`

---

## Lab 6: Undo a mistake

**Situation:** something went wrong. The right command depends on how far the change has travelled.

**6a. File edited, not staged:** throw the edit away.

```bash
echo "wrong line" >> schemas.sql
git status --short
git restore schemas.sql
git status --short
```

Output:

```text
$ git status --short
 M schemas.sql
```

**6b. File staged by mistake:** take it out of staging, keep the edit.

```bash
echo "password=123" > secret.txt
git add secret.txt
git restore --staged secret.txt
git status --short
rm secret.txt
```

Output:

```text
$ git status --short
?? secret.txt
```

**6c. Committed, not pushed:** undo the commit, keep the work.

```bash
echo "-- draft" > draft.sql && git add draft.sql && git commit -m "Wrong mesage"
git reset --soft HEAD~1
git status --short
git commit -m "S360-104 Add draft"
```

Output:

```text
$ echo "-- draft" > draft.sql && git add draft.sql && git commit -m "Wrong mesage"
[DEV ac67364] Wrong mesage
 1 file changed, 1 insertion(+)
 create mode 100644 draft.sql
$ git status --short
A  draft.sql
$ git commit -m "S360-104 Add draft"
[DEV b409b4b] S360-104 Add draft
 1 file changed, 1 insertion(+)
 create mode 100644 draft.sql
```

**6d. Already pushed:** do not rewrite. Add a new commit that reverses it.

```bash
git push
git revert --no-edit HEAD
git push
git log --oneline -3
```

Output:

```text
$ git push
To /home/cloud/git-lab/remote.git
   104f6ed..b409b4b  DEV -> DEV
$ git revert --no-edit HEAD
[DEV 44a2d62] Revert "S360-104 Add draft"
 Date: Thu Dec 24 05:09:51 2026 +0000
 1 file changed, 1 deletion(-)
 delete mode 100644 draft.sql
$ git push
To /home/cloud/git-lab/remote.git
   b409b4b..44a2d62  DEV -> DEV
$ git log --oneline -3
44a2d62 Revert "S360-104 Add draft"
b409b4b S360-104 Add draft
104f6ed S360-102 Create customer table
```

| Where is the mistake? | Command | Work kept? |
|---|---|---|
| Edited only | `git restore <file>` | No |
| Staged | `git restore --staged <file>` | Yes |
| Committed, not pushed | `git reset --soft HEAD~1` | Yes |
| Only the last message is wrong, not pushed | `git commit --amend -m "..."` | Yes |
| Pushed | `git revert <hash>` | Reversed by a new commit |

---

## Lab 7: Urgent work in the middle of a story

**Situation:** half-finished edits, and another branch is needed right now.

**Commands:** `stash`, `stash pop`

```bash
git checkout -b feature/S360-105
echo "-- half done" >> schemas.sql
git stash
git status --short
git checkout DEV
git checkout feature/S360-105
git stash pop
```

Output:

```text
$ git checkout -b feature/S360-105
Switched to a new branch 'feature/S360-105'
$ git stash
Saved working directory and index state WIP on feature/S360-105: 44a2d62 Revert "S360-104 Add draft"
$ git checkout DEV
Switched to branch 'DEV'
Your branch is up to date with 'origin/DEV'.
$ git checkout feature/S360-105
Switched to branch 'feature/S360-105'
$ git stash pop
On branch feature/S360-105
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   schemas.sql

no changes added to commit (use "git add" and/or "git commit -a")
Dropped refs/stash@{0} (e8a0f204d9a059a9e4065d80b11dbc55e39d82af)
```

`stash` puts the edits in a drawer, `stash pop` takes them out again. New untracked files need `git stash -u`.

```bash
git restore schemas.sql
git checkout DEV
git branch -d feature/S360-105
```

Output:

```text
$ git checkout DEV
Switched to branch 'DEV'
Your branch is up to date with 'origin/DEV'.
$ git branch -d feature/S360-105
Deleted branch feature/S360-105 (was 44a2d62).
```

---

## Lab 8: Merge conflict

**Situation:** two people changed the same line. (Both changes are made on one laptop here to keep it short.)

**Commands:** `merge`, `add`, `commit`, `merge --abort`

```bash
git checkout -b feature/S360-106
echo "# Subscriber 360 Platform" > README.md && git commit -am "S360-106 Title by Ravi"
git checkout DEV
echo "# Subscriber 360 Project" > README.md && git commit -am "Title by Neha"
git checkout feature/S360-106
git merge DEV
cat README.md
```

Output:

```text
$ git checkout -b feature/S360-106
Switched to a new branch 'feature/S360-106'
$ echo "# Subscriber 360 Platform" > README.md && git commit -am "S360-106 Title by Ravi"
[feature/S360-106 54bdd9a] S360-106 Title by Ravi
 1 file changed, 1 insertion(+), 2 deletions(-)
$ git checkout DEV
Switched to branch 'DEV'
Your branch is up to date with 'origin/DEV'.
$ echo "# Subscriber 360 Project" > README.md && git commit -am "Title by Neha"
[DEV 0ca6c03] Title by Neha
 1 file changed, 1 insertion(+), 2 deletions(-)
$ git checkout feature/S360-106
Switched to branch 'feature/S360-106'
$ git merge DEV
Auto-merging README.md
CONFLICT (content): Merge conflict in README.md
Automatic merge failed; fix conflicts and then commit the result.
$ cat README.md
<<<<<<< HEAD
# Subscriber 360 Platform
=======
# Subscriber 360 Project
>>>>>>> DEV
```

Between `<<<<<<<` and `=======` is the current branch; below it, up to `>>>>>>>`, is the incoming one. Open the file, keep the right text and delete the three marker lines. Then:

```bash
echo "# Subscriber 360 Data Platform" > README.md
git add README.md
git commit -m "Resolve title conflict"
git log --oneline --graph -4
```

Output:

```text
$ git commit -m "Resolve title conflict"
[feature/S360-106 424dfc1] Resolve title conflict
$ git log --oneline --graph -4
*   424dfc1 Resolve title conflict
|\  
| * 0ca6c03 Title by Neha
* | 54bdd9a S360-106 Title by Ravi
|/  
* 44a2d62 Revert "S360-104 Add draft"
```

To give up and go back to before the merge: `git merge --abort`

---

## Lab 9: Release from DEV to UAT

**Situation:** one story is ready for UAT, others are not.

**Commands:** `cherry-pick`

```bash
git checkout DEV && git push
git checkout -b UAT origin/UAT
git checkout -b feature/S360-107-uat
git log --oneline --reverse origin/UAT..origin/DEV
```

Output:

```text
$ git checkout DEV && git push
Switched to branch 'DEV'
Your branch is ahead of 'origin/DEV' by 1 commit.
  (use "git push" to publish your local commits)
To /home/cloud/git-lab/remote.git
   44a2d62..0ca6c03  DEV -> DEV
$ git checkout -b UAT origin/UAT
Switched to a new branch 'UAT'
branch 'UAT' set up to track 'origin/UAT'.
$ git checkout -b feature/S360-107-uat
Switched to a new branch 'feature/S360-107-uat'
$ git log --oneline --reverse origin/UAT..origin/DEV
37c4589 S360-101 Create schemas
fec0058 S360-103 Add owner
4af27fe Neha: roles
cc063a0 Ravi: grants
104f6ed S360-102 Create customer table
b409b4b S360-104 Add draft
44a2d62 Revert "S360-104 Add draft"
0ca6c03 Title by Neha
```

Pick only the commit that is ready (here *S360-101*; use the hash from the list):

```bash
git cherry-pick -x $(git log origin/DEV --format=%h --grep="S360-101")
git log --oneline
git push -u origin feature/S360-107-uat
```

Output:

```text
$ git cherry-pick -x $(git log origin/DEV --format=%h --grep="S360-101")
[feature/S360-107-uat dd4147b] S360-101 Create schemas
 Date: Thu Dec 24 05:09:50 2026 +0000
 1 file changed, 1 insertion(+)
 create mode 100644 schemas.sql
$ git log --oneline
dd4147b S360-101 Create schemas
01be6b0 S360-000 Project setup
$ git push -u origin feature/S360-107-uat
To /home/cloud/git-lab/remote.git
 * [new branch]      feature/S360-107-uat -> feature/S360-107-uat
branch 'feature/S360-107-uat' set up to track 'origin/feature/S360-107-uat'.
```

Then raise a PR with base `UAT`. `-x` writes the original hash into the message, so it can be traced back to DEV. If a conflict appears, `git cherry-pick --abort` goes back.

---

## Lab 10: "I deleted my branch by mistake"

**Situation:** a branch with unmerged work is gone.

**Commands:** `reflog`, `branch <name> <hash>`

```bash
git checkout DEV
git checkout -b feature/important
echo "-- important" > important.sql && git add important.sql && git commit -m "Important work"
git checkout DEV
git branch -D feature/important
git reflog -4
```

Output:

```text
$ git checkout DEV
Switched to branch 'DEV'
Your branch is up to date with 'origin/DEV'.
$ git checkout -b feature/important
Switched to a new branch 'feature/important'
$ echo "-- important" > important.sql && git add important.sql && git commit -m "Important work"
[feature/important eeb1675] Important work
 1 file changed, 1 insertion(+)
 create mode 100644 important.sql
$ git checkout DEV
Switched to branch 'DEV'
Your branch is up to date with 'origin/DEV'.
$ git branch -D feature/important
Deleted branch feature/important (was eeb1675).
$ git reflog -4
0ca6c03 HEAD@{0}: checkout: moving from feature/important to DEV
eeb1675 HEAD@{1}: commit: Important work
0ca6c03 HEAD@{2}: checkout: moving from DEV to feature/important
0ca6c03 HEAD@{3}: checkout: moving from feature/S360-107-uat to DEV
```

The commit still exists. Bring the branch back with its hash:

```bash
git branch feature/important $(git reflog --format="%h %gs" | grep "commit: Important work" | head -1 | cut -d" " -f1)
git log --oneline -1 feature/important
```

Output:

```text
$ git log --oneline -1 feature/important
eeb1675 Important work
```

**Remember:** committed work can almost always be recovered. Work that was never committed cannot. Commit often.

---

## Daily routine (one story)

| Step | Command |
|---|---|
| 1. Start from the latest DEV | `git checkout DEV` then `git pull` |
| 2. New branch | `git checkout -b feature/S360-102` |
| 3. Work, then check | `git status` and `git diff` |
| 4. Save | `git add <files>` then `git commit -m "S360-102 ..."` |
| 5. Share | `git push -u origin feature/S360-102` |
| 6. PR on GitHub | Squash and merge, Delete branch |
| 7. Clean up | `git checkout DEV`, `git pull --prune`, `git branch -D feature/S360-102` |

## Which command when?

| I want to... | Command |
|---|---|
| Know where I am and what changed | `git status` |
| See my edits line by line | `git diff` |
| See staged edits | `git diff --staged` |
| See history | `git log --oneline -10` |
| See who changed each line | `git blame <file>` |
| Know what is new on GitHub, without changing my files | `git fetch` |
| Update my branch from GitHub | `git pull` |
| Switch branch | `git checkout <branch>` |
| See all branches | `git branch -a` |
| Remove deleted GitHub branches from the list | `git fetch --prune` |
| See which GitHub repository is linked | `git remote -v` |
| Compare DEV with UAT | `git diff origin/DEV origin/UAT` |
| Get back something lost | `git reflog` |

## Handle with care

| Command | Risk | Safer choice |
|---|---|---|
| `git push --force` | Deletes teammates' commits on GitHub | `git pull --rebase`, then `git push` |
| `git reset --hard` | Deletes uncommitted edits for good | `git stash` first |
| `git clean -fd` | Deletes untracked files for good | `git clean -nd` shows them first |
| `git branch -D` | Deletes a branch even if it is not merged | `git branch -d` |
| `git init` inside an existing project | Not needed; run it only once per project | `git status` shows if a repository already exists |

## Class exercise

Work in pairs, one as Ravi and one as Neha. For each case, name the command first, then try it.

1. The branch was deleted on GitHub but `git branch -a` still shows it.
2. `git push` says *fetch first*.
3. GitHub says *No commits between DEV and feature*.
4. A password file was added with `git add`, but not committed.
5. A wrong commit is already in DEV on GitHub.
6. Edits are half done and a colleague needs help on another branch.

**Answers:** 1. `git fetch --prune`. 2. `git pull --rebase`, then `git push`. 3. Commit on the feature branch, then `git push`. 4. `git restore --staged <file>` and add it to `.gitignore`. 5. `git revert <hash>` through a PR. 6. `git stash`, later `git stash pop`.
