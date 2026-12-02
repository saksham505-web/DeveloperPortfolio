# API Summary

## What is a REST API?

A REST API lets one program request data from another over HTTP. Each resource has its own URL, and methods such as GET and POST say what to do with it. The reply usually comes back as JSON.

## HTTP status codes observed

| Code | Meaning | Where I saw it |
|---|---|---|
| 200 | The request succeeded | GitHub user profile and JSONPlaceholder `/posts` |
| 404 | The requested resource was not found | JSONPlaceholder `/posts/0` |

## jq filter used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `{ ... }` builds a new JSON object with only the chosen fields.
- `name:.name` copies the `name` field.
- `repos:.public_repos` copies `public_repos` and renames it to `repos`.
- `followers:.followers` copies the follower count.
- `joined:.created_at` copies the account creation date and renames it to `joined`.

## Files

- `github_profile.json`: my GitHub profile response
- `sample_posts.json`: posts from JSONPlaceholder
- `fetch_summary.py`: reads both files and prints a summary (`python3 API/fetch_summary.py`)
