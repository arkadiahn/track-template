# Level3 track

Your platform lives in this repo. Plan the work in small tickets, build each one
on a branch, and finish it through a pull request that a classmate reviews.

## Day 1

1. Install the GitHub CLI and sign in: `gh auth login`
2. Run the setup once: `bash setup.sh`
3. Accept your classmates' invitations:
   ```bash
   gh api user/repository_invitations --jq '.[].id' | xargs -I{} gh api -X PATCH user/repository_invitations/{}
   ```

## Working on a ticket (example: #3)

| Step | What to do | Board status |
| --- | --- | --- |
| 1. Open a ticket | **Issues → New issue** → Exploration or Implementation. Fill in Goal, Tasks, Scope, Expected result. Set **Week** in the sidebar under Projects | Todo (automatic) |
| 2. Start work | `gh issue develop 3 --checkout`, then set Status to **In progress** | In progress |
| 3. Commit | `git commit -m "Add kubeconfig (#3)"` (every commit names its ticket) | In progress |
| 4. Open a pull request | `git push -u origin HEAD`, then `gh pr create --web`. The description starts with `Closes #3`. Set Status to **In review** | In review |
| 5. Review | A random classmate is assigned. They run `gh pr checkout <PR number>`, try it, then approve or request changes | In review |
| 6. Fix | Push more commits to the same branch | In review |
| 7. Merge | After approval, **Merge pull request** and delete the branch | Done (automatic) |

**Exploration tickets** follow the same steps. Put the result (a comparison, an
architecture overview) in `docs/` as a Markdown file, so the reviewer can read it.

**Reviewing:** plan about 25% of your time for reviews. Questions you can't settle
together go to the next standup or the mentor.
