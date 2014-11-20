Articles:

- http://martinfowler.com/articles/microservices.html

Notes:

Microservices need to be suitably independent so that they can be deployed
separately. They can get coupled together in a few ways.

Shared versions of libraries.

Since you have 16 repositories, you can end up with lots of duplication. If you
want to switch to py.test, you have to do it 16 times. Hence, they can fall out
of sync.

Antipatterns:

- Tight coupling via using Celery with pickle, or having exceptions raised
  across the wire.

- Installing from Github.
