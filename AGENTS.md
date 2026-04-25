Please write a small test program, and a small test dynamic library which the test program relies on.

Please write code to test the following four circumstances:
1. The test program and the dynamic library are both compiled and linked with ASAN
2. The test program is compiled and linked with ASAN, but the dynamic library is not
3. The test program is not compiled and linked with ASAN, but the dynamic library is

Please generate the code for the test program and dynamic library, and generate a Makefile to build both the test program and the dynamic library under the three circumstances mentioned above.