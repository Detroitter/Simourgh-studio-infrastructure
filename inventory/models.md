# ComfyUI Model Inventory

**Last audited:** 2026-12-26  
**Model storage:** Shared and local ComfyUI model directories.

## 1. Storage Locations

| Storage | Path |
|---|---|
| Shared models | `D:\Comfy-Desktop\ComfyUI-Shared\models` |
| Local models | `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\models` |

The shared directory contains the majority of the diffusion models and supporting components. Some model families, including Chatterbox and Depth Anything V2, use the local ComfyUI model directory.

## 2. Main Diffusion Models

**Location:** Shared `models\diffusion_models`

| Model File | Family / Type |
|---|---|
| `z_image_turbo_bf16.safetensors` | Z-Image Turbo |
| `flux-2-klein-4b-fp8.safetensors` | FLUX.2 Klein 4B |
| `qwen_image_edit_2511_fp8mixed.safetensors` | Qwen Image Edit 2511 |
| `ace_step_v1.5_xl_turbo_bf16.safetensors` | ACE-Step 1.5 XL Turbo |
| `wan2.2_ti2v_5B_fp16.safetensors` | Wan 2.2 TI2V 5B |
| `wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors` | Wan 2.2 I2V 14B High Noise |
| `wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors` | Wan 2.2 I2V 14B Low Noise |
| `wan2.2_fun_control_5B_bf16.safetensors` | Wan 2.2 Fun Control 5B |
| `wan2.2_fun_control_high_noise_14B_fp8_scaled.safetensors` | Wan 2.2 Fun Control 14B High Noise |
| `wan2.2_fun_control_low_noise_14B_fp8_scaled.safetensors` | Wan 2.2 Fun Control 14B Low Noise |
| `trellis_2_int8_convrot.safetensors` | Trellis 2 |
| `pixal3d_int8_convrot.safetensors` | Pixal3D |
| `relayvsr_x2_lightx2v_int8_convrot.safetensors` | RelayVSR X2 |

## 3. LoRAs

**Location:** Shared `models\loras`

| File | Associated Model Family |
|---|---|
| `Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors` | Qwen Image Edit |
| `wan2.2_i2v_lightx2v_4steps_lora_v1_high_noise.safetensors` | Wan 2.2 I2V High Noise |
| `wan2.2_i2v_lightx2v_4steps_lora_v1_low_noise.safetensors` | Wan 2.2 I2V Low Noise |

## 4. Text Encoders

**Location:** Shared `models\text_encoders`

| File |
|---|
| `qwen_0.6b_ace15.safetensors` |
| `qwen_2.5_vl_7b_fp8_scaled.safetensors` |
| `qwen_3_4b.safetensors` |
| `qwen_4b_ace15.safetensors` |
| `umt5_xxl_fp8_e4m3fn_scaled.safetensors` |

These files are supporting components used by compatible model architectures and workflows. They are not independent image or video generation models.

## 5. VAE Components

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

## 6. Segmentation and Vision Components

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

**Important correction:** The installed Depth Anything V2 model is ViT-L FP32, not the Small variant previously mentioned in the initial inventory.

## 7. Audio and Speech Models

### Chatterbox

**Location:** Local `models\tts`

Two Chatterbox variants are present:

- Chatterbox Classic
- Chatterbox Turbo

The Classic assets include:

| File | Location |
|---|---|
| `s3gen.safetensors` | `tts\chatterbox\` |
| `ve.safetensors` | `tts\chatterbox\` |
| `conds.pt` | `tts\chatterbox\` |
| `t3_cfg.safetensors` | `tts\chatterbox\` |
| `tokenizer.json` | `tts\chatterbox\` |
| `s3gen.safetensors` | `tts\_shared\` |
| `ve.safetensors` | `tts\_shared\` |

The Turbo assets include:

- `s3gen.safetensors`
- `s3gen_meanflow.safetensors`
- `t3_turbo_v1.safetensors`
- `t3_turbo_v1.yaml`
- `conds.pt`
- `ve.safetensors`
- `added_tokens.json`
- `merges.txt`
- `tokenizer_config.json`
- `vocab.json`

**Note:** Some Chatterbox files are duplicated between the shared and Classic directories. The inventory records their locations without assuming that the copies are interchangeable.

### Kokoro

**Location:** `custom_nodes\comfyui-kokoro`

| Asset | Size |
|---|---:|
| `kokoro_v1.onnx` | 310.45 MB |
| `voices_v1.bin` | 26.91 MB |

These are runtime assets installed alongside the Kokoro custom node, not files in the standard model directory.

## 8. Upscaling

**Location:** Shared `models\upscale_models`

| File | Component |
|---|---|
| `RealESRGAN_x4plus.safetensors` | RealESRGAN x4 Plus |

## 9. Model Inventory Status

The following distinctions must be maintained in future reports:

| Status | Meaning |
|---|---|
| Reported | Model was mentioned or planned for installation. |
| Downloaded | Model files have been downloaded. |
| Installed | Files are present in the expected location. |
| Verified | File presence and relevant configuration have been checked. |
| Tested | A compatible workflow has been executed successfully. |

### Current evidence

- Model files listed in this document were found in the audited storage locations.
- SAM 2.1 has been tested successfully, including mask output.
- Chatterbox, Kokoro, and Depth Anything V2 custom nodes appeared in the startup log.
- Presence of a model file does not establish that its workflow has been tested.
- The remaining model families should be marked as installed or verified according to file and configuration evidence, not automatically marked as tested.

## 10. GitHub Storage Policy

**Do not upload model weights or runtime assets to this repository.**

The repository should contain:

- Model inventory and manifests.
- Model names and file paths.
- File sizes and formats.
- Precision and quantization information when reliably identified.
- Source URLs and download references.
- Checksums for integrity verification.
- Installation and testing status.
- Workflow documentation and compatibility notes.

Actual model weights, large binary assets, generated images, and generated videos remain on the workstation or their designated storage locations.

## 11. Future Automation Requirements

The automated inventory system should:

1. Scan both shared and local model directories.
2. Detect model files by extension and directory.
3. Record file name, relative path, size, and last-modified date.
4. Calculate SHA-256 checksums where appropriate.
5. Identify model families and supporting components.
6. Record precision or quantization from filenames when explicitly indicated.
7. Detect new, removed, or changed files between audits.
8. Generate Markdown and CSV inventories.
9. Preserve separate installation and workflow-testing statuses.
