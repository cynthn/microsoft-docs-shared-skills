---
name: migrate-public-pr
description: Migrate a pull request from a public Microsoft Docs repository to the corresponding private (-pr) repository while preserving original commit history and authorship, then automatically create a new PR and assign to original creator. Use when: moving PR from public to private repo, pulling changes from public repo, migrating external contributions, preserving git history from public PRs, bringing external PR to private staging.
---

# Migrate Public PR to Private Repo

## Overview

This skill automates the process of migrating a pull request from a public Microsoft Docs repository (e.g., `azure-compute-docs`) to the corresponding private repository (e.g., `azure-compute-docs-pr`) while preserving the original commit history, authorship, and timestamps.

## When to Use

- **Moving external contributions**: When a contributor submits a PR to the public repo but you need to work on it internally
- **Staging for review**: When you want to see the complete file on your staging site before publication
- **Internal corrections**: When you need to make additional edits to an external contribution
- **Preserving attribution**: When you want to maintain proper git history and author attribution

## Process

The skill automates the complete migration workflow:

1. **Extract PR information** from the GitHub URL using GitHub API
2. **Get original PR details** (title, description, creator/assignee)
3. **Create a branch** named after the PR number (e.g., `439`)
4. **Pull the PR directly** from the public repository using GitHub's PR refs
5. **Push to origin** and preserve original commit history
6. **Create new pull request** automatically in the private repository
7. **Assign to original creator** and copy relevant details from original PR

## Usage Examples

- "Move PR #411 from azure-compute-docs to azure-compute-docs-pr"
- "Migrate the public PR about SAC instructions to private repo"
- "Pull over https://github.com/MicrosoftDocs/azure-compute-docs/pull/411"
- "Bring the external contribution to our private repository"

## Technical Details

## Technical Details

### Complete Workflow

```bash
# 1. Get original PR information via GitHub API
# → Fetch title, description, creator, assignees

# 2. Create branch named after PR number  
git checkout -b {pr_number}

# 3. Pull PR directly from public repo (preserves original commits)
git pull {public_repo_url} pull/{pr_number}/head

# 4. Push to private repository
git push origin {pr_number}

# 5. Create pull request via GitHub API
# → Copy title from original PR
# → Reference original PR in description  
# → Target: MicrosoftDocs/{private-repo}:main

# 6. Assign reviewers/assignees
# → Assign original PR creator
# → Copy any additional assignees from original
```

### GitHub API Integration

The skill now leverages GitHub's REST API to:
- **Fetch original PR metadata**: title, description, creator, assignees
- **Create new PR automatically**: no manual PR creation needed
- **Smart assignment**: assigns original creator as reviewer/assignee
- **Preserve context**: links back to original PR for reference

### Why This Approach Works

- **Preserves original commits**: Uses git pull instead of cherry-pick to avoid conflicts
- **Maintains authorship**: Original author information and timestamps are preserved
- **Handles complex PRs**: Works with multiple commits and file changes
- **Standard workflow**: Follows the user's established prmover.sh pattern

### Advantages Over Manual Cherry-Pick

- No merge conflicts from different base branches
- All commits preserved with original SHAs
- Faster and more reliable than manual recreation
- Handles complex commit histories automatically

## Required Information

To use this skill, provide either:
- **GitHub PR URL**: `https://github.com/MicrosoftDocs/{repo}/pull/{number}`
- **PR number + repository name**: e.g., "PR 411 from azure-compute-docs"

## Expected Outcome

- **New branch** named `{pr_number}` with all original commits preserved
- **Automatic pull request creation** in `MicrosoftDocs/{private-repo}`
- **Original creator assigned** as reviewer/assignee on new PR
- **Smart PR description** with reference to original public PR
- **Proper attribution maintained** throughout git history
- **Ready for review** - no manual PR setup required

## Implementation Notes

### Automatic PR Creation
- **Title**: Copies from original PR 
- **Description**: References original PR with link for context
- **Target**: Always `MicrosoftDocs/{repo-name}-pr:main` (upstream)
- **Assignees**: Original PR creator + any additional assignees

### Assignment Logic
- **Primary assignee**: Original PR creator from public repo
- **Additional assignees**: Preserved from original PR if applicable  
- **Reviewer rights**: Original creator can review and merge in private repo

## Tools Required

This enhanced skill leverages:
- **Git commands**: For repository migration and branch management
- **GitHub API tools**: For PR metadata retrieval and creation
- **GitHub PR management tools**: For automatic assignment and review requests

### API Endpoints Used
- `GET /repos/{owner}/{repo}/pulls/{pull_number}` - Fetch original PR details
- `POST /repos/{owner}/{repo}/pulls` - Create new PR in private repo  
- `POST /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` - Assign reviewers

## Error Handling

The skill includes robust error handling for:
- **Invalid PR URLs**: Validates GitHub URL format and repository access
- **API failures**: Graceful fallback to manual PR creation if API unavailable  
- **Assignment failures**: Reports assignment issues but continues with PR creation
- **Repository access**: Verifies permissions on both public and private repos