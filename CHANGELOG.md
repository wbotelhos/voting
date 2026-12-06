## v0.6.0

### Break Changes

- Ruby 3.2 and older are no longer supported. The minimum Ruby version is now 3.3.

### News

- `resource.voted_by?(author, value = nil, scope: nil)`: the same answer of `author.voted?`, read from memory when `votes_records` is loaded;
- `resource.score(scope: nil)`: `positive - negative`, or `0` when there is no voting;
- `Voting::Voting#score`: `positive - negative`.

### Updates

- `voting(scope:)` no longer triggers an N+1 when the `voting_records` association is already loaded;
- `Voting::Vote` and `Voting::Voting` answer `in_scope?`, and `Voting::Vote` answers `authored_by?` and `with_value?`;
- The model extension is installed with `ActiveSupport.on_load(:active_record)`;
- Tests, linter and CI run on GitHub Actions with Ruby 3.3, 3.4 and 4.0.

### Fixes

- The install migration used `mull: false` instead of `null: false` on `voting_votings.estimate`.

## v0.5.0

### Update

- Support for Rails 6;
- Support for Ruby 2.6.5.

## v0.4.0

### Updates

- Now is possible pass string on vote value.

## v0.3.0

### News

- Added method `status` to return the status of some vote record.

### Updates

- The voting warm up registers is only made on creation to avoid overhead.

## v0.2.0

### News

- The Rails dependency was reduced to only activerecord;
- The `voted?` method now support ask if the vote was `positive` or `negative`.

## v0.1.0

- First release.
