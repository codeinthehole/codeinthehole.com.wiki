Distinguishing features:

- HTML templating
- Dependency injection (similar to py.test fixtures)
- Directives (similar to Django template filters)

Strange design decisions:

- Using py.test style dependency injection, which breaks when JS is minified and so you have to work around it.
- Templating doesn't work for `src` attributes so you have to use `ng-src` - special case workaround