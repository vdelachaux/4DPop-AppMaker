# Prepare build inputs action

Loads dependencies declared in `dependencies.json` into the components directory and removes a packaged component from the build inputs. The dependency download step runs on macOS and Windows; the removal step runs on either platform.

## Usage

After checking out the repository, use the action with the component name to remove (without the `.4dbase` suffix):

```yaml
- uses: vdelachaux/4DPop-AppMaker/.github/actions/prepare-build-inputs@main
  with:
    component-name: 4DPop AppMaker
```

The `dependencies-file`, `components-directory`, and `packaged-components-directory` inputs can override the default paths (`Project/Sources/dependencies.json`, `Components`, and `BUILD/Components`). Pin `uses` to a release tag or commit SHA when using this action in other repositories.
