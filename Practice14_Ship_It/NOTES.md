# Where Things Go

## Dependency injection
The uploaded UsersModel already accepted a repository in its constructor. The new interface allows the arrange step to pass FakeUserRepository(fail: true). A model that constructs its own HTTP repository internally cannot be arranged this way.

## Widget extraction
A const widget has its own element, rebuild scope and DevTools entry.
A widget test can pump the header, filter, empty view or error view independently.

## Trace captured during the malformed-latitude experiment
User 1, Leanne Graham, received numeric address.geo.lat (-37.3159) instead of the expected JSON string. Temporarily passing the parser error through the repository produced this trace in Flutter.

```text
type 'double' is not a subtype of type 'String' in type cast
#0      new Geo.fromJson (package:users_api/features/users/geo.dart:5:39)
#1      new Address.fromJson (package:users_api/features/users/address.dart:17:18)
#2      new User.fromJson (package:users_api/features/users/user.dart:25:24)
#3      HttpUserRepository._parse (package:users_api/features/users/http_user_repository.dart:13:17)
#4      MappedListIterable.elementAt (dart:_internal/iterable.dart:425:31)
#5      ListIterator.moveNext (dart:_internal/iterable.dart:354:26)
#6      new _GrowableList._ofEfficientLengthIterable (dart:core-patch/growable_array.dart:189:27)
#7      new _GrowableList.of (dart:core-patch/growable_array.dart:150:28)
#8      new List.of (dart:core-patch/array_patch.dart:39:18)
#9      ListIterable.toList (dart:_internal/iterable.dart:224:7)
#10     HttpUserRepository.getAll (package:users_api/features/users/http_user_repository.dart:21:38)
<asynchronous suspension>
#11     UsersModel.load (package:users_api/features/users/users_model.dart:28:22)
<asynchronous suspension>
#12     main.<anonymous closure> (file:///workspace/scratch/67ee5bb6e985/samira13/test/features/users/malformed_response_test.dart:19:10)
<asynchronous suspension>
#13     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:215:9)
<asynchronous suspension>
#14     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:213:7)
<asynchronous suspension>
#15     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:258:9)
<asynchronous suspension>

```

The message names the actual double and the required String. Frame #0, geo.dart:5:39, identifies the cast. Follow HttpUserRepository.getAll across the asynchronous suspension to UsersModel.load. The cast belongs in the parser because it enforces the wire format. The repository translates that mismatch into BadResponseException('users: lat is not a String') so the screen can display its generic error.
