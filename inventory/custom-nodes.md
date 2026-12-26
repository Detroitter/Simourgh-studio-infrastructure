# Custom Nodes Inventory

**Last audited:** 2026-12-26  
**ComfyUI installation:** `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\custom_nodes`

## 1. Installed Custom Nodes

| Custom Node | Repository | Branch | Installed Commit |
|---|---|---|---|
| ComfyUI-Chatterbox | [wildminder/ComfyUI-Chatterbox](https://github.com/wildminder/ComfyUI-Chatterbox) | main | `7175b1e42d652e12482da57c1b44f74194649c4a` |
| ComfyUI-DepthAnythingV2 | [kijai/ComfyUI-DepthAnythingV2](https://github.com/kijai/ComfyUI-DepthAnythingV2) | main | `553187872eeb1d52e50dc53209fa57e569609a72` |
| comfyui-kokoro | [stavsap/comfyui-kokoro](https://github.com/stavsap/comfyui-kokoro) | main | `cfb59b5605b351e196182c836f0b48c1a784e52f` |
| ComfyUI-Manager | [ltdrdata/ComfyUI-Manager](https://github.com/ltdrdata/ComfyUI-Manager) | main | `1b937068b1e9579abcf85d032fff55c338b615a8` |
| ComfyUI-segment-anything-2 | [kijai/ComfyUI-segment-anything-2](https://github.com/kijai/ComfyUI-segment-anything-2) | main | `0c35fff5f382803e2310103357b5e985f5437f32` |

## 2. Node Loading Status

| Custom Node | Startup Evidence | Status |
|---|---|---|
| ComfyUI-Chatterbox | Listed in startup log | Loaded |
| ComfyUI-DepthAnythingV2 | Listed in startup log | Loaded |
| comfyui-kokoro | Listed in startup log | Loaded |
| ComfyUI-segment-anything-2 | Listed in startup log | Loaded |
| ComfyUI-Manager | Startup tasks completed | Startup sequence completed |

**Important:** Successful node loading does not automatically mean every workflow or optional feature has been tested.

## 3. Python Dependencies

The following packages were identified during the dependency audit.

| Package | Installed Version |
|---|---:|
| s3tokenizer | 0.3.0 |
| huggingface-hub | 2.2.0 |
| accelerate | 1.16.0 |
| kokoro-onnx | 0.6.1 |
| onnxruntime | 1.32.0 |
| numpy | 2.5.4 |
| requests | 2.34.2 |
| tqdm | 4.70.1 |
| GitPython | 3.2.1 |
| PyGithub | 2.10.0 |
| transformers | 5.20.2 |
| typer | 0.27.3 |
| rich | 15.0.0 |
| typing-extensions | 4.16.0 |
| toml | 0.10.2 |
| uv | 0.13.4 |
| chardet | 7.7.0 |
| packaging | 26.3 |
| nh3 | 0.3.8 |

### Optional dependency

`matrix-nio` was not found in the Python environment.

The ComfyUI-Manager source references this package for Matrix sharing. The startup log indicates that the Matrix sharing feature is disabled because the dependency is absent.

This is an optional feature and was not treated as a core installation failure.

## 4. Kokoro Downloaded Assets

The following files are present inside the Kokoro custom node directory:

| Asset | Size |
|---|---:|
| `kokoro_v1.onnx` | 310.45 MB |
| `voices_v1.bin` | 26.91 MB |

These are downloaded runtime assets, not source-code changes. They must not be committed to the Git repository.

The Kokoro repository has two untracked asset files in its working directory. This is expected based on the current installation and does not indicate modified source code.

## 5. Dependency Verification

The following check was completed:

```powershell
python -m pip check
```

Result:

```text
No broken requirements found.
```

This confirms that pip did not detect broken installed package requirements. It does not guarantee that every optional feature or workflow dependency is installed.

## 6. Audit Notes

- All five custom-node repositories were identified.
- Their installed branches and commit IDs were recorded.
- Four nodes were explicitly listed in the startup log.
- ComfyUI-Manager startup tasks completed.
- Kokoro runtime assets are present locally.
- Matrix sharing is disabled because `matrix-nio` is absent.
- No custom-node source modifications were identified. Kokoro's untracked files are downloaded runtime assets.

## 7. Future Automation Requirements

The inventory script should eventually collect:

1. Custom-node folder name.
2. Git remote URL.
3. Current branch.
4. Current commit hash.
5. Git working-tree status.
6. Declared Python requirements.
7. Installed dependency versions.
8. Startup/loading status, where available.

Runtime assets should be inventoried separately from Git source files.
