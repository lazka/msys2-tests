#!/bin/bash

MAKEFLAGS= exec make -C "$(dirname -- "$0")"
