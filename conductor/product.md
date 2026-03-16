# Product Definition

## Project Name

orange

## Description

A CLI tool for importing Hacker News content into Karakeep.

## Problem Statement

It's nice to be able to read the HN stories without going to HN.

## Target Users

People who don't want to go to HN, but still like interesting links.

## Key Goals

- Add local state tracking to prevent duplicate imports and reimports
- Fix the Karakeep "PDF bug" by checking local state before submitting (PDFs aren't deduplicated by Karakeep)
- Allow users to delete from Karakeep without future runs reimporting the same links
