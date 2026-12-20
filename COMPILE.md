# Compiling

This steps are only needed in case you want to recompile `bliplay.wasm`.

## 0. Setup `emscripten`

Install the `emscripten` enviroment (e.g. with `brew`):

```sh
$ brew install emscripten
```

## 1. Checkout

Checkout the submodules:

```sh
git submodule update --init --recursive
```


## 2. Build

Build `bliplay.js` and `bliplay.wasm`:

```sh
$ make
```

## Running

You can now run `index.html` on a webserver. Opening it directly from the file system may not work. Or by running the following, which will start a nginx container:

```sh
make server-start
```

## Some Articles

- <https://medium.com/@eliamaino/calling-c-functions-from-javascript-with-emscripten-first-part-e99fb6eedb22>
- <https://stackoverflow.com/questions/41875728/pass-a-javascript-array-as-argument-to-a-webassembly-function>
