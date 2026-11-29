// SPDX-License-Identifier: MIT
// Copyright (c) 2026 OpenLF2 contributors

#pragma once
#include "openlf2/core/result.hpp"
#include <memory>
#include <span>
#include <cstdint>

namespace openlf2 {
// deflate: a raw deflate stream as ZIP files hold it (standard blocks, no zlib header); nsis_deflate is NSIS's own variant
// (its stored blocks have no length check), so it cannot read ZIP data.
enum class Compression : std::uint8_t { stored, zlib, bzip2, nsis_deflate, deflate };
class Decompressor {
public:
    virtual ~Decompressor() = default;
    // NSIS does not store decoded file sizes; expected_size=0 permits a bounded
    // unknown size for nsis_deflate. Other methods require an exact size.
    virtual Result<Bytes> decode(Compression method, std::span<const char> input,
                                 std::size_t expected_size) const = 0;
};
std::unique_ptr<Decompressor> make_decompressor();
// zlib's compress() format (a zlib stream at the default level), as the original's recordings use.
class Compressor {
public:
    virtual ~Compressor() = default;
    virtual Result<Bytes> encode(std::span<const char> input) const = 0;
};
std::unique_ptr<Compressor> make_compressor();
}
