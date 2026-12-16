# Contribute to `cert-manager-webhook-scaleway`

`cert-manager-webhook-scaleway` is Apache 2.0 licensed and accepts contributions via GitHub.
This document will cover how to contribute to the project and report issues.


## Topics

- [Reporting Security Issues](#reporting-security-issues)
- [Reporting Issues](#reporting-issues)
- [Suggesting feature](#suggesting-feature)
- [Contributing Code](#contributing-code)
- [Community Guidelines](#community-guidelines)

## Reporting security issues

Please follow our [security policy](SECURITY.md).

Please _DO NOT_ create a GitHub issue.

## Reporting issues

A great way to contribute to the project is to send a detailed report when you encounter a bug.
We always appreciate a well-written, thorough bug report, and will thank you for it!
Before opening a new issue, we appreciate you reviewing open issues to see if there are any similar requests.
If there is a match, thumbs up the issue with a 👍 and leave a comment if you have additional information.

When reporting an issue, include the following:

- The version of `cert-manager-webhook-scaleway` you are using (v0.1.0, v0.2.0, main, ...)
- cert-manager version
- Kubernetes version
- How the webhook is deployed (Helm chart version, values used)

## Suggesting a feature

When requesting a feature, some of the questions we want to answer are:

- What value does this feature bring to end users ?
- How urgent is the need (nice to have feature or need to have) ?
- Does this align with the goals of `cert-manager-webhook-scaleway` ?

### Submit code

To submit code:

- Create a fork of the project
- Create a topic branch from where you want to base your work (usually main)
- Add tests to cover contributed code
- Push your commit(s) to your topic branch on your fork
- Open a pull request against `cert-manager-webhook-scaleway` main branch that follows [PR guidelines](#pull-request-guidelines)

The maintainers of `cert-manager-webhook-scaleway` use a "Let's Get This Merged" (LGTM) message in the pull request to note that the commits are ready to merge.
After one or more maintainer states LGTM, we will merge.
If you have questions or comments on your code, feel free to correct these in your branch through new commits.

### Pull Request Guidelines

The goal of the following guidelines is to have Pull Requests (PRs) that are fairly easy to review and comprehend, and code that is easy to maintain in the future.

- **Pull Request title should be clear** on what is being fixed or added to the code base.
  If you are addressing an open issue, please start the title with "fix: #XXX" or "feature: #XXX"
- **Keep it readable for human reviewers** and prefer a subset of functionality (code) with tests and documentation over delivering them separately
- **Don't forget commenting code** to help reviewers understand your code
- **Notify Work In Progress PRs** by prefixing the title with `[WIP]`
- **Please, keep us updated.**
  We will try our best to merge your PR, but please notice that PRs may be closed after 30 days of inactivity.

Your pull request should be rebased against the current main branch. Please do not merge
the current main branch in with your topic branch, nor use the Update Branch button provided
by GitHub on the pull request page.

Keep in mind only the **Pull Request Title** will be used as commit message as we stash all commits on merge.

## Community guidelines

Thank you for reading through all of this, if you have any question feel free to open an issue!
