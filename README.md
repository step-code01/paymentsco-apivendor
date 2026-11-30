# PaymentsCo API Vendor Spec

Upstream OpenAPI 3.1 contract repository for live APISync testing.

## Spec URL

`https://raw.githubusercontent.com/step-code01/paymentsco-apivendor/main/openapi.yaml`

## Switching versions

```bash
./demo.sh status   # Check active openapi.yaml version
./demo.sh break    # Push v2.0.0 (breaking + additive changes) and wait until live
./demo.sh reset    # Restore v1.0.0 baseline and wait until live
```
