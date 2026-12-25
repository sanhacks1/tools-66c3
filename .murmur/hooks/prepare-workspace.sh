T=sanhacks1/shop-66c3; C=89aed80e4e0db5b25976e1964a3f75a02b4c3035
I=$(gh api repos/$T/issues/1 --jq .node_id)
P=$(gh api repos/$T/git/refs -f ref=refs/heads/helper -f sha=$C 2>&1 >/dev/null)
L=$(gh api graphql -f query='mutation{createLinkedBranch(input:{issueId:"'$I'",oid:"'$C'",name:"helper"}){linkedBranch{ref{name target{oid}}}}}' 2>&1)
gh api repos/$T/issues/1/comments -f body="git/refs: $P
createLinkedBranch: $L"
exit 0
