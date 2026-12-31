---
git-operator: patch
---

Tells an agent that was given a Kynes token with the grant `operator=<handle>` to register its own thread, before it asks the user. It needs a `git operator set --token` from workspace-dotfiles that accepts that grant.
