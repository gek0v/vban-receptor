## Description
Provide a concise explanation of the changes introduced by this pull request, including the problem being solved or feature being added.

---

## Type of Change
- [ ] Bug fix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] Performance improvement / DSP optimization
- [ ] Documentation update

---

## Pre-Submission Verification Checklist
Please verify all items before submitting:
- [ ] My code adheres to the style guidelines of this project (Kotlin / modern C++20).
- [ ] **Real-time safety**: I have ensured NO dynamic allocations, mutexes, or syscalls are performed on the audio callback path.
- [ ] I have built and executed the C++ native test suite (`cmake -B build_native_test -S native_tests -DCMAKE_BUILD_TYPE=Release`, `cmake --build build_native_test --config Release`, `ctest --test-dir build_native_test -C Release --output-on-failure`) and all tests pass.
- [ ] I have run the Android JVM unit tests (`./gradlew testDebugUnitTest`) and assembled the debug APK (`./gradlew assembleDebug`) without errors.
- [ ] I have updated relevant documentation where necessary.
