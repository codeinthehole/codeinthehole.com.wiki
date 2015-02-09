Articles:

- http://martinfowler.com/articles/microservices.html
- http://www.brunton-spall.co.uk/post/2014/05/21/what-is-a-microservice-and-why-does-it-matter/
- http://blog.ingineering.it/post/110741562854/microservices-have-you-met-devops
- http://highscalability.com/blog/2014/4/8/microservices-not-a-free-lunch.html

Notes:

Microservices need to be suitably independent so that they can be deployed
separately. They can get coupled together in a few ways.

Shared versions of libraries.

Difficulties

- Since you have 16 repositories, you can end up with lots of duplication. If you
  want to switch to py.test, you have to do it 16 times. Hence, they can fall out
  of sync.

- Setting up a new environment is tricky (unless you get the automation right).
  Eg, a new stage/test env involves provisioning lots of servers and plumbing
  them together. => how does external QA test a new version of a particular
  service?

- Features split across multiple service and become hard to test as a whole.
  Perhaps a sign that the boundaries are wrong.

Antipatterns:

- Tight coupling via using Celery with pickle, or having exceptions raised
  across the wire.

- Installing from Github.

Ideas:

- Use protocol buffers instead of JSON - http://blog.codeclimate.com/blog/2014/06/05/choose-protocol-buffers/

Use a single repo to start with as interfaces need to change a lot and
coordination can be a pain.

You don't get architectural boundaries right to start with and changes in the
contracts between services is painful.

Microservices lead to lots of yak-shaving - fields/buffalo image etc
