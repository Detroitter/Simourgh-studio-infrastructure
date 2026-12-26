# ComfyUI Model Inventory

**Last audited:** 2026-12-26  
**Scanner:** Inventory-Models.ps1 v1.1  
**Model storage:** Shared and local ComfyUI model directories.

## 1. Storage Locations

| Storage | Path |
|---|---|
| Shared models | `D:\Comfy-Desktop\ComfyUI-Shared\models` |
| Local models | `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\models` |

The shared directory contains the majority of the diffusion models and supporting components. Chatterbox and Depth Anything V2 use the local ComfyUI model directory.

## 2. Automated Inventory Summary

The read-only v1.1 scanner found **120 files** occupying **181.32 GB** across the shared and local model roots.

| Storage root | Files | Size |
|---|---:|---:|
| Shared | 39 | 172.34 GB |
| Local | 81 | 8.98 GB |
| **Total** | **120** | **181.32 GB** |

| Scanner classification | Files | Meaning |
|---|---:|---|
| ModelWeight | 45 | Weight artifacts, including model components, LoRAs, VAEs and encoders |
| SupportingAsset | 9 | Tokenizers and related runtime/configuration assets |
| Configuration | 11 | Files under the ComfyUI configs directory |
| CacheMetadata | 30 | Hugging Face cache and metadata files |
| Placeholder | 25 | Zero-byte ComfyUI folder placeholder files |
| **Total** | **120** | |

**Classification note:** `ModelWeight` means a file is a model-weight artifact based on its extension and scanner rules. It does not imply that every file is an independent or standalone model. A number of these files are architecture components such as text encoders, VAEs, LoRAs, and speech-model subcomponents. The scanner preserves every file and its relative path; it does not merge entries based on matching filenames.

The timestamped CSV and Markdown scan reports are generated locally under `reports/inventory/`. They are audit outputs, not model assets.

## 3. Main Diffusion Models

**Location:** Shared `models\diffusion_models`

| Model File | Family / Type |
|---|---|
| `z_image_turbo_bf16.safetensors` | Z-Image Turbo |
| `flux-2-klein-4b-fp8.safetensors` | FLUX.2 Klein 4B |
| `qwen_image_edit_2511_fp8mixed.safetensors` | Qwen Image Edit 2511 |
| `acestep_v1.5_xl_turbo_bf16.safetensors` | ACE-Step 1.5 XL Turbo |
| `wan2.2_ti2v_5B_fp16.safetensors` | Wan 2.2 TI2V 5B |
| `wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors` | Wan 2.2 I2V 14B High Noise |
| `wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors` | Wan 2.2 I2V 14B Low Noise |
| `wan2.2_fun_control_5B_bf16.safetensors` | Wan 2.2 Fun Control 5B |
| `wan2.2_fun_control_high_noise_14B_fp8_scaled.safetensors` | Wan 2.2 Fun Control 14B High Noise |
| `wan2.2_fun_control_low_noise_14B_fp8_scaled.safetensors` | Wan 2.2 Fun Control 14B Low Noise |
| `trellis_2_int8_convrot.safetensors` | Trellis 2 |
| `pixal3d_int8_convrot.safetensors` | Pixal3D |
| `relayvsr_x2_lightx2v_int8_convrot.safetensors` | RelayVSR X2 |

## 4. LoRAs

**Location:** Shared `models\loras`

| File | Associated Model Family |
|---|---|
| `Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors` | Qwen Image Edit |
| `wan2.2_i2v_lightx2v_4steps_lora_v1_high_noise.safetensors` | Wan 2.2 I2V High Noise |
| `wan2.2_i2v_lightx2v_4steps_lora_v1_low_noise.safetensors` | Wan 2.2 I2V Low Noise |

## 5. Text Encoders

**Location:** Shared `models\text_encoders`

| File |
|---|
| `qwen_0.6b_ace15.safetensors` |
| `qwen_2.5_vl_7b_fp8_scaled.safetensors` |
| `qwen_3_4b.safetensors` |
| `qwen_4b_ace15.safetensors` |
| `umt5_xxl_fp8_e4m3fn_scaled.safetensors` |

These files are supporting components used by compatible model architectures and workflows. They are not independent image or video generation models.

## 6. VAE Components

**Location:** Shared `models\vae`

| File |
|---|
| `ace_1.5_vae.safetensors` |
| `ae.safetensors` |
| `flux2-vae.safetensors` |
| `qwen_image_vae.safetensors` |
| `relayvsr_flash_vae_x2_fp32.safetensors` |
| `trellis_2_shape_vae_bf16.safetensors` |
| `trellis_2_texture_vae_bf16.safetensors` |
| `wan_2.1_vae.safetensors` |
| `wan2.2_vae.safetensors` |

## 7. Segmentation, Vision, Geometry and Background Removal

**Shared model directory**

| Directory | File | Component |
|---|---|---|
| `sam2` | `sam2.1_hiera_large-fp16.safetensors` | SAM 2.1 Hiera Large |
| `clip_vision` | `dino_v3_L_naf_fp32.safetensors` | DINOv3 |
| `background_removal` | `birefnet.safetensors` | BiRefNet |
| `geometry_estimation` | `moge_2_vitl_normal_fp16.safetensors` | MoGe 2 |

**Local model directory**

| Directory | File | Component |
|---|---|---|
| `depthanything` | `depth_anything_v2_vitl_fp32.safetensors` | Depth Anything V2 ViT-L FP32 |

The installed Depth Anything V2 artifact is ViT-L FP32, not the Small variant mentioned in the initial inventory.

## 8. Audio and Speech Models

### Chatterbox Classic

**Location:** Local `models\tts\chatterbox\`

| Relative path | File | Size |
|---|---|---:|
| `tts\chatterbox\_shared\` | `s3gen.safetensors` | 1007.54 MB |
| `tts\chatterbox\_shared\` | `ve.safetensors` | 5.43 MB |
| `tts\chatterbox\chatterbox\` | `s3gen.safetensors` | 1007.54 MB |
| `tts\chatterbox\chatterbox\` | `t3_cfg.safetensors` | 2031 MB |
| `tts\chatterbox\chatterbox\` | `ve.safetensors` | 5.43 MB |
| `tts\chatterbox\chatterbox\` | `conds.pt` | 0.10 MB |
| `tts\chatterbox\chatterbox\` | `tokenizer.json` | 0.02 MB |

### Chatterbox Turbo

**Location:** Local `models\tts\chatterbox-turbo\`

| Relative path | File | Size |
|---|---|---:|
| `tts\chatterbox\chatterbox-turbo\` | `s3gen.safetensors` | 1007.54 MB |
| `tts\chatterbox\chatterbox-turbo\` | `s3gen_meanflow.safetensors` | 1015.54 MB |
| `tts\chatterbox\chatterbox-turbo\` | `t3_turbo_v1.safetensors` | 1826.74 MB |
| `tts\chatterbox\chatterbox-turbo\` | `ve.safetensors` | 5.43 MB |
| `tts\chatterbox\chatterbox-turbo\` | `conds.pt` | 0.16 MB |
| `tts\chatterbox\chatterbox-turbo\` | `t3_turbo_v1.yaml` | 0.01 MB |
| `tts\chatterbox\chatterbox-turbo\` | `added_tokens.json` | 0 MB |
| `tts\chatterbox\chatterbox-turbo\` | `special_tokens_map.json` | 0 MB |
| `tts\chatterbox\chatterbox-turbo\` | `tokenizer_config.json` | 0 MB |
| `tts\chatterbox\chatterbox-turbo\` | `merges.txt` | 0.44 MB |
| `tts\chatterbox\chatterbox-turbo\` | `vocab.json` | 0.95 MB |

The repeated filenames in these tables are separate file entries at separate paths. The inventory does not assume that similarly named files are interchangeable or remove them as duplicates.

### Kokoro

**Location:** `custom_nodes\comfyui-kokoro`

| Asset | Size |
|---|---:|
| `kokoro_v1.onnx` | 310.45 MB |
| `voices_v1.bin` | 26.91 MB |

These are runtime assets installed alongside the Kokoro custom node, not files in the standard model directory.

## 9. Upscaling

**Location:** Shared `models\upscale_models`

| File | Component |
|---|---|
| `RealESRGAN_x4plus.safetensors` | RealESRGAN x4 Plus |

## 10. Model Inventory Status

The following distinctions must be maintained in future reports:

| Status | Meaning |
|---|---|
| Reported | Model was mentioned or planned for installation. |
| Downloaded | Model files have been downloaded. |
| Installed | Files are present in the expected location. |
| Verified | File presence and relevant configuration have been checked. |
| Tested | A compatible workflow has been executed successfully. |

### Current evidence

- The scanner confirmed the listed model-weight and supporting-asset files are present in the audited storage locations.
- SAM 2.1 has been tested successfully, including mask output.
- Chatterbox, Kokoro, and Depth Anything V2 custom nodes appeared in the startup log.
- The presence of model files does not establish that their workflows have been tested.
- Other model families should be marked as installed or verified according to file and configuration evidence, not automatically marked as tested.

## 11. GitHub Storage Policy

**Do not upload model weights or runtime assets to this repository.**

The repository should contain:

- Model inventory and manifests.
- Model names and file paths.
- File sizes and formats.
- Precision and quantization information when reliably identified.
- Source URLs and download references.
- Checksums for integrity verification where appropriate.
- Installation and testing status.
- Workflow documentation and compatibility notes.

Actual model weights, large binary assets, generated images, and generated videos remain on the workstation or their designated storage locations.

## 12. Inventory Automation Requirements

The automated inventory system should:

1. Scan both shared and local model directories.
2. Detect files by extension and directory.
3. Record file name, relative path, size, and last-modified date.
4. Calculate SHA-256 checksums only when appropriate; avoid unnecessary hashing of very large files during routine scans.
5. Identify model families and supporting components without treating every weight file as a standalone model.
6. Record precision or quantization from filenames when explicitly indicated.
7. Detect new, removed, or changed files between audits.
8. Generate Markdown and CSV inventories.
9. Preserve separate installation, verification, and workflow-testing statuses.
10. Keep model weights and runtime binaries out of Git.
