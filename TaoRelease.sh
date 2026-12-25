#!/bin/bash

# 1. Ghi thông tin Nguồn và Thời gian hiện tại vào file Release
cat <<EOF > Release
Origin: Phuc Nguyen Repo
Label: Phuc Nguyen Vlog
Suite: stable
Version: 1.0
Codename: ios
Architectures: iphoneos-arm iphoneos-arm64
Components: main
Description: Kho luu tru Tweak cua Phuc Nguyen Vlog
Date: $(date -Ru)
EOF

# 2. Hàm tự động tính dung lượng và mã Hash của các file
generate_hash() {
    local hash_cmd=$1
    local hash_name=$2
    echo "${hash_name}:" >> Release
    # Script sẽ tự động tìm xem bạn có những file nào dưới đây để tính toán
    for file in Packages Packages.bz2 Packages.gz Packages.zst; do
        if [ -f "$file" ]; then
            # Tính mã Hash
            local hash=$($hash_cmd "$file" | awk '{print $1}')
            # Tính dung lượng (Byte)
            local size=$(wc -c < "$file" | tr -d ' ')
            # Ghi vào file Release theo đúng định dạng chuẩn
            printf " %s %16s %s\n" "$hash" "$size" "$file" >> Release
        fi
    done
}

# 3. Chạy hàm tính toán cho 4 loại mã bảo mật
generate_hash "md5sum" "MD5Sum"
generate_hash "sha1sum" "SHA1"
generate_hash "sha256sum" "SHA256"
generate_hash "sha512sum" "SHA512"

echo "Tuyet voi! Da tao xong file Release chuan 100%."