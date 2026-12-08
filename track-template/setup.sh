#!/usr/bin/env bash
# Run once after creating your repo from the template:  bash setup.sh
set -e
REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
ME=$(gh api user -q .login)
echo "Setting up $REPO"

# 1. Commit check on your machine
git config core.hooksPath .githooks
chmod +x .githooks/commit-msg

# 2. Ticket labels used by the forms
gh label create exploration    --color 1D76DB --force
gh label create implementation --color 0E8A16 --force

# 3. Invite the other students, so they can review your pull requests
grep -v '^\s*$' .github/reviewers.txt | while read -r user; do
  [ "$user" = "$ME" ] && continue
  gh api -X PUT "repos/$REPO/collaborators/$user" > /dev/null && echo "Invited $user"
done

# 4. Protect main: changes only through a pull request with 1 approval
gh api -X PUT "repos/$REPO/branches/main/protection" --input - > /dev/null <<'EOF'
{
  "required_status_checks": null,
  "enforce_admins": true,
  "required_pull_request_reviews": { "required_approving_review_count": 1 },
  "restrictions": null
}
EOF

echo "Done. Now accept your classmates' invitations:"
echo "  gh api user/repository_invitations --jq '.[].id' | xargs -I{} gh api -X PATCH user/repository_invitations/{}"
