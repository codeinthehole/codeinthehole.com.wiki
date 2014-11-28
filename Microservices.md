Articles:

- http://martinfowler.com/articles/microservices.html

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

Antipatterns:

- Tight coupling via using Celery with pickle, or having exceptions raised
  across the wire.

- Installing from Github.

Ideas:

- Use protocol buffers instead of JSON - http://blog.codeclimate.com/blog/2014/06/05/choose-protocol-buffers/
