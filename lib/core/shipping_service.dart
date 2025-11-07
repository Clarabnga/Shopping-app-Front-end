const String shippingData = """
[
  {
    "code": "JNI",
    "name": "Jalur Ngirim Instan(JNI)",
    "costs": [
      {
        "service": "REG",
        "description": "Layanan Reguler",
        "cost": 6.00,
        "etd": "2-3 DAYS"
      },
      {
        "service": "YES",
        "description": "Yakin Esok Sampai",
        "cost": 11.00,
        "etd": "1 DAY"
      }
    ]
  },
  {
    "code": "TIKI",
    "name": "Tinggal Kirim(TIKI)",
    "costs": [
      {
        "service": "REG",
        "description": "Layanan Reguler",
        "cost": 7.00,
        "etd": "2-3 DAYS"
      },
      {
        "service": "ONS",
        "description": "Over Night Service",
        "cost": 11.00,
        "etd": "1 DAY"
      }
    ]
  },

   {
    "code": "KILAT",
    "name": "Kirim Kilat",
    "costs": [
      {
        "service": "REG",
        "description": "Layanan Reguler",
        "cost": 6.00,
        "etd": "2-3 DAYS"
      },
      {
        "service": "Speedy",
        "description": "Layanan Suuperr",
        "cost": 12.00,
        "etd": "1 DAY"
      }
    ]
  }
]
""";