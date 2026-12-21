#import "/shared/template.typ": todo

= Target Distribution

// Purpose: how each deliverable is packaged, signed, and delivered to its target.
// Duplicate the "Target 1" section for every distinct target (e.g. container image,
// web host, package registry, desktop installer, mobile store, CLI binary).

== Target 1
// Rename to the concrete target, e.g. "Container Image", "Package Registry", or "Desktop App".

=== Packaging and Artifact
// Build command, artifact format (OCI image, wheel, tarball, binary, store bundle), and build flags.
#todo[Describe how the release artifact is built and packaged.]

=== Signing and Integrity
// Checksums, SBOM, signing keys/certificates, and safe key storage (never commit keys).
#todo[Describe artifact signing, provenance, or integrity checks (or mark N/A).]

=== Hosting or Distribution Channel
// Registry, store track, release page, server host, or self-hosted deployment channel.
#todo[Describe the hosting or distribution channel and release tracks.]

=== Target Requirements
// Minimum OS/runtime versions, permissions, store/registry metadata, or hardware limits.
#todo[List target platform or channel requirements the artifact must meet.]
