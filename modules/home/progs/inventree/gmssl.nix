{ lib
, buildPythonPackage
, fetchFromGitHub
, setuptools
, pycryptodomex
}:

buildPythonPackage rec {
  pname = "gmssl";
  version = "3.2.2";
  pyproject = true;
  build-system = [ setuptools ];

  src = fetchFromGitHub {
    owner = "py-gmssl";
    repo = "py-gmssl";
    rev = "v${version}";
    hash = "sha256-P0X0G1iMk/CXo1Z1UemIIg6M95Wk6NnWjfZX632Pvyk=";
  };

  dependencies = [ pycryptodomex ];

  # setup.py declares no test runner (tests_require = []), and tests/
  # is a plain unittest script - not wired into the build.
  doCheck = false;

  pythonImportsCheck = [ "gmssl" ];

  meta = {
    description = "Pure-Python SM2/SM3/SM4 implementation";
    homepage = "https://github.com/py-gmssl/py-gmssl";
    license = lib.licenses.mit; # GitHub says MIT, setup.py says BSD - see note
    maintainers = [ ];
  };
}
