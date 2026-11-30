# PaymentsCo API Vendor Spec

Upstream OpenAPI 3.1 contract repository for live APISync testing.

## Spec URL (Instant GitHub Contents API)

`https://api.github.com/repos/step-code01/paymentsco-apivendor/contents/openapi.yaml`

## Switching versions

```bash
./demo.sh status   # Check active openapi.yaml version
./demo.sh break    # Push v2.0.0 (breaking + additive changes) and verify immediately
./demo.sh reset    # Restore v1.0.0 baseline and verify immediately
```
