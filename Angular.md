Strange design decisions:

- Using py.test style dependency injection, which breaks when JS is minified and so you have to work around it.