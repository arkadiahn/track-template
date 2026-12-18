# Level3 track

Your platform lives in this repo. Plan your work in tickets, build it on branches,
and get it reviewed by a classmate through a pull request.

## Day 1

1. Install the GitHub CLI and sign in: `gh auth login`
2. Clone your repo: `gh repo clone arkadiahn/<your-repo>`
3. Run the setup once inside it: `bash setup.sh`

## Three kinds of ticket

| Ticket | What it is | Review |
| --- | --- | --- |
| **Topic** | A folder for several tickets (add them with **Create sub-issue**) | One review for the whole topic |
| **Implementation** | Something you build | Reviewed with its topic, or on its own if it isn't in one |
| **Exploration** | Something you find out | None on its own; post the result as a comment, then close it |

Open tickets with **Issues → New issue** and always pick one of the three forms.

## Working on a topic (example: topic #10 with tickets #11 and #12)

| Step | What to do |
| --- | --- |
| 1. Start | `gh issue develop 10 --checkout` creates the topic branch. Set the topic to **In progress** |
| 2. Work | Commit each ticket's work on the topic branch: `git commit -m "Add kubeconfig (#11)"` |
| 3. Pull request | `git push -u origin HEAD`, then `gh pr create --web`. The description starts with `Closes #10` and lists the topic's tickets. Set the topic to **In review** |
| 4. Review | Ask a classmate, or let one pick it from the **In review** view. If changes are requested, fix them on the same branch |
| 5. Merge | After approval, **Merge pull request**. The topic closes and moves to **Done** |

A ticket inside a topic never gets its own pull request. A topic with only exploration
tickets has no pull request: the reviewer reviews it with a comment on the topic ending in
`Review: approved`, and only then is the topic closed.

## Working on a single ticket (example: #3)

Same steps with the ticket's own number: `gh issue develop 3 --checkout`, commits like
`git commit -m "Fix login (#3)"`, a pull request with `Closes #3`, one review, merge.
