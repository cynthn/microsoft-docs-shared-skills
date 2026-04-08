# Microsoft Docs - Shared Skills

This repository contains GitHub Copilot skills for Microsoft Docs content teams.

## Available Skills

### 🔄 migrate-public-pr
**Purpose**: Migrate pull requests from public Microsoft Docs repositories to private (-pr) repositories while preserving commit history and automatically creating PRs with proper assignment.

**Use when**:
- Moving external contributions from public to private repos
- Staging PRs for internal review  
- Preserving git history and attribution
- Automating the complete migration workflow

**Example**: "Pull over https://github.com/MicrosoftDocs/azure-storage-docs/pull/123"

## Installation Options

### Option A: Clone to Personal Skills Folder
```bash
git clone https://github.com/{your-org}/shared-docs-skills.git ~/shared-docs-skills
ln -s ~/shared-docs-skills/.github/skills/migrate-public-pr ~/.copilot/skills/migrate-public-pr
```

### Option B: Add to Specific Repository
```bash
# In your docs repository root
git submodule add https://github.com/{your-org}/shared-docs-skills.git .shared-skills
ln -s .shared-skills/.github/skills/migrate-public-pr .github/skills/migrate-public-pr
```

### Option C: Manual Copy
```bash
# Copy skill to your personal skills folder
cp -r .github/skills/migrate-public-pr ~/.copilot/skills/
```

## Usage

After installation, the skill will be available in VS Code Copilot:
- Type `/migrate-public-pr` for manual invocation
- Or simply describe your task: "Move PR #123 from azure-compute-docs to azure-compute-docs-pr"

## Contributing

To add new shared skills:
1. Create skill folder: `.github/skills/{skill-name}/`
2. Add `SKILL.md` with proper frontmatter
3. Test with your team
4. Submit PR with documentation

## Requirements

- VS Code with GitHub Copilot extension  
- Access to both public and private Microsoft Docs repositories
- GitHub CLI or API access for automatic PR creation