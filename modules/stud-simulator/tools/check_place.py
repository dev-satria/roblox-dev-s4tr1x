#!/usr/bin/env python3
"""Cek cepat file .rbxlx/.rbxmx: python tools/check_place.py game.rbxlx"""
import re, sys, collections
import xml.etree.ElementTree as ET

root = ET.parse(sys.argv[1]).getroot()
bad = collections.Counter()
refs = collections.Counter(i.get("referent") for i in root.iter("Item"))
bad["referent ganda"] = sum(v - 1 for v in refs.values())
for item in root.iter("Item"):
    p = item.find("Properties")
    if p is None:
        continue
    if p.find("int[@name='TextSize']") is not None:
        bad["TextSize bertipe int"] += 1
    if p.findtext("bool[@name='TextScaled']") == "true" and p.findtext("bool[@name='TextWrapped']") != "true":
        bad["TextScaled tanpa TextWrapped"] += 1
    if p.findtext("token[@name='Material']") == "288":
        bad["part neon (info)"] += 1
    src = p.findtext("*[@name='Source']") or ""
    if re.search(r"require\(\s*\d|getfenv|loadstring", src):
        print("PERIKSA script:", p.findtext("*[@name='Name']"))
for k, v in bad.items():
    if v:
        print(f"{k}: {v}")
print("selesai,", len(refs), "instance")
