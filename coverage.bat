call flutter pub get
call flutter test --coverage
perl C:\ProgramData\chocolatey\lib\lcov\tools\bin\lcov --remove coverage/lcov.info '*.g.dart' '*.part.dart' '*/generated/*' -o coverage/lcov.info
perl C:\ProgramData\chocolatey\lib\lcov\tools\bin\genhtml coverage/lcov.info -o coverage/html
call .\coverage\html\index.html