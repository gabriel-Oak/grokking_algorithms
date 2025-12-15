import 'package:grokking_algorithms/binary_search/names.dart';

int linearSearch(List<String> searchingList, String name) {
  int result = -1;
  int index = 0;

  while (result < 0 && index < searchingList.length) {
    final item = searchingList[index];
    if (item == name) result = index;
    index++;
  }

  return result;
}

/// Receive a sorted list of names and a name to search
/// and return the index of the name
int binarySearch(List<String> searchingList, String name) {
  int low = 0;
  int high = searchingList.length - 1;

  while (low <= high) {
    final middle = ((high - low) ~/ 2) + low;
    final item = searchingList[middle];
    final comparison = item.compareTo(name);

    print('Low $low');
    print('Middle $middle');
    print('High $high');
    print('\n');

    if (comparison == 0) {
      /// It's equal
      return middle;
    } else if (comparison < 0) {
      /// Name > middle item
      low = middle + 1;
    } else {
      /// Name < middle item
      high = middle - 1;
    }
  }

  return -1;
}

void main(List<String> args) {
  final name = args.first;
  final searchingListPrefetch = searchingList; // pre generate list

  var stopwatch = Stopwatch()..start();
  final index = binarySearch(searchingListPrefetch, name);
  stopwatch.stop();
  print('Execution time: ${stopwatch.elapsedMicroseconds} microseconds');
  print('Execution time: ${stopwatch.elapsedMilliseconds} ms');
  print('Execution time: ${stopwatch.elapsed}'); // Duration object
  print('Algorithm index: $index');
  print('');

  stopwatch = Stopwatch()..start();
  final lIndex = linearSearch(searchingList, name);
  stopwatch.stop();
  print('Linear execution time: ${stopwatch.elapsedMicroseconds} microseconds');
  print('Linear execution time: ${stopwatch.elapsedMilliseconds} ms');
  print('Algorithm index: $lIndex');
  print('');

  stopwatch = Stopwatch()..start();
  print('Real proof ${searchingList.indexOf(name)}');
  stopwatch.stop();
  print('Execution time: ${stopwatch.elapsedMicroseconds} microseconds');
  print('Execution time: ${stopwatch.elapsedMilliseconds} ms');
  print('Execution time: ${stopwatch.elapsed}'); // Duration object

  // Execution time: 417 microseconds // ~= 150 mc without execution prints
  // Execution time: 0 ms
  // Execution time: 0:00:00.000417
  // Algorithm index: 9999998

  // Linear execution time: 24960 microseconds
  // Linear execution time: 24 ms
  // Algorithm index: 9999998

  // Real proof 9999998
  // Execution time: 21451 microseconds
  // Execution time: 21 ms
  // Execution time: 0:00:00.021451
}
