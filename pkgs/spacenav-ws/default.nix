{
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  hatchling,
  fastapi,
  numpy,
  rich,
  typer,
  uvicorn,
  websockets,
}:

buildPythonPackage (finalAttrs: {
  pname = "spacenav-ws";
  version = "0.1.5";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jordens";
    repo = "spacenav-ws";
    rev = "c320a33fa3a5b0542d39481d6337b7434adb8b0f";
    hash = "sha256-MuFJjEFwfC/FrYW6dvtLHF8qq3XtjVUr334/Raq73Vs=";
  };

  build-system = [ hatchling ];

  dependencies = [
    fastapi
    numpy
    rich
    typer
    uvicorn
    websockets
  ];
})
