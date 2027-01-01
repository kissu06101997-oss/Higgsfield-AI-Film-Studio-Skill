# 3-Panel Headless Character Sheet Specification ("A character sheet, not a portfolio")

## Why 3 Panels Beats 15-Panel Grids
- **15-panel turnarounds overload video models**: Multiple small heads at different resolutions cause the model to average or randomly pick lower-detail wide-shot faces, producing identity drift shot to shot.
- **3 panels = maximum pixel budget on 1 face + unambiguous front/back wardrobe**.

## Exact Visual Checklist (All 6 Must Pass)
| # | Requirement | Purpose |
| :--- | :--- | :--- |
| **01** | **Dark neutral grey background** | Prevents sky/room colors or gradients from bleeding into scenes |
| **02** | **3/4 face portrait = ~25–30% of sheet** | Gives high-res facial geometry, nose/jaw angle, and hair volume |
| **03** | **Full-body front & back panels cut at the neck** | Forces video model to use ONLY the portrait for the face even in wide shots |
| **04** | **A catchlight + readable iris color** | Prevents dead/uncanny AI eyes |
| **05** | **Asymmetric face, real skin** | Birthmarks, pores, subtle asymmetry eliminate plastic/symmetrical AI tells |
| **06** | **No colored rim light, no 3D-render look** | Ensures natural film lighting integration in any location |

*(Optional)*: Add a small zoomed-in square inset between the headless front and back panels for critical chest emblems, patches, or back-zipper hardware.

## Model & Resolution Rules
- **Generate Sheet In**: `Seedream 5.5` at **4K** (maximum detail for downstream video reference).
- **Never Generate Sheets In**: `Nano Banana` (waxy skin, symmetrical head-on drift) or `GPT Image 2.6` (over-sharpened lashes/edges, warm cast, halos in video).

## Continuity / Script Supervisor State Rule
Create a separate 3-panel 4K sheet (and Video ID if voice/demeanor shifts) whenever a character changes:
- Wardrobe (`@char_rv1_selena_v1` vs `@char_rv1_selena_smart_v1`)
- Battle damage / injury (`@char_az2_leo_scar_v1`)
- Cybernetics / weapons (`@char_az2_leo_flamethrower_v1`, `@char_az2_leo_chainsaw_v1`)
- Haircut / age jump (`@char_hg_roko_v7` -> `_v8` -> `_v9`)
