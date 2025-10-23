# Windows Setup Tool


***

## 1. **OpenTofu**

- [Official Install Guide](https://opentofu.org/docs/intro/install/)
- [GitHub Releases](https://opentofu.org/docs/intro/install/windows/)

**ติดตั้ง:**

```powershell
winget install OpenTofu.OpenTofu
```

หรือ scoop:

```powershell
scoop install opentofu
```

**ตรวจสอบ:**

```powershell
tofu version
```


***

## 2. **Scoop**

- [Official Site](https://scoop.sh)
- [Install Script](https://get.scoop.sh)

**ติดตั้ง:**

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

**ตรวจสอบ:**

```powershell
scoop --version
```


***

## 3. **Atmos**

- [Install Guide](https://atmos.tools/install/)

**ติดตั้ง:**

```powershell
scoop install atmos
```

**เพิ่ม PATH:**

```powershell
setx PATH "$env:PATH;$env:USERPROFILE\scoop\apps\atmos\current"
```

**ตรวจสอบ:**

```powershell
atmos version
```


***

## 4. **Terramate**

- [Official Install Docs](https://terramate.io/docs/cli/installation)
- [GitHub Releases](https://github.com/terramate-io/terramate/releases)

**ติดตั้ง:**

- ดาวน์โหลด zip ตามลิงก์ข้างต้น
- แตก zip แล้วนำ terramate.exe ไปไว้ที่

```
C:\Users\nicha\Tool\terramate
```

- เปลี่ยนชื่อไฟล์ให้เป็น terramate.exe ถ้ายังไม่ตรง

**เพิ่ม PATH:**

```powershell
setx PATH "$env:PATH;$env:USERPROFILE\Tool\terramate"
```

**ตรวจสอบ:**

```powershell
terramate version
```


***

## 5. **OPA (Open Policy Agent)**

- [GitHub Releases](https://github.com/open-policy-agent/opa/releases)

**ติดตั้ง:**

- ดาวน์โหลด zip ตามลิงก์ข้างบน
- แตก zip แล้วนำ opa.exe ไปไว้ใน

```
C:\Users\nicha\Tool\opa
```

- เปลี่ยนชื่อไฟล์ให้เป็น opa.exe ถ้ายังไม่ตรง

**เพิ่ม PATH:**

```powershell
setx PATH "$env:PATH;$env:USERPROFILE\Tool\opa"
```

**ตรวจสอบ:**

```powershell
opa version
```


***

## 6. **TFLint**

- [GitHub](https://github.com/terraform-linters/tflint)
- [Chocolatey](https://community.chocolatey.org/packages/tflint)
- [winget package](https://winstall.app/apps/TerraformLinters.tflint)

**ติดตั้ง:**

```powershell
winget install --id=TerraformLinters.tflint -e
```

**ตรวจสอบ:**

```powershell
tflint --version
```


***

## 7. **tfsec**

- [Official Install Guide](https://aquasecurity.github.io/tfsec/v1.20.0/guides/installation/)

**ติดตั้ง:**

```powershell
scoop install tfsec
```

**เพิ่ม PATH:**

```powershell
setx PATH "$env:PATH;$env:USERPROFILE\scoop\apps\tfsec\current"
```

**ตรวจสอบ:**

```powershell
tfsec --version
```


***

> ทุกเครื่องมือ หลังเพิ่ม PATH ด้วย setx ต้องปิด/เปิดใหม่ cmd หรือ PowerShell เพื่อให้อ่านค่า environment variable ใหม่
> ต้อง rename เป็น .exe ชื่อเดียวกับ command ที่จะใช้เรียกใน terminal
> ถ้า run command ตรวจสอบไม่ได้ ให้เช็ค PATH, ชื่อไฟล์, และโฟลเดอร์อีกครั้ง

